cast三条命令和输出：
# 1）
cast call 0x8888888888888888888888888888888888888888  "_gasPriceCoeffPer1000()" --rpc-url https://lasna-rpc.rnk.dev/ | cast to-dec
1000

# 2）
cast call 0x8888888888888888888888888888888888888888  "_extraGas()" --rpc-url https://lasna-rpc.rnk.dev/ | cast to-dec 
100000

# 3）
cast call 0x8888888888888888888888888888888888888888  "_maxChargeGas()" --rpc-url https://lasna-rpc.rnk.dev/ | cast to-dec
50000

# 1. 一次 react() 的费用怎么算？（fee = 基础 gas 价格 × 系数 × (实际消耗 gas + 固定附加 gas)）
不论是系统合约调用react, 还是代理回调合约调用回调合约，均按同一个计算公式计费：fee = 基础 gas 价格 × 系数 × (实际消耗 gas + 固定附加 gas)。 基础gas价格为tx.gasprice 和 block.basefee较大值。系数为查询到的_gasPriceCoeffPer1000除以1000，固定附加gas等于_extraGas。

# 2，balance、reserves、debt 分别是什么？为什么「只要有一点 debt，合约就停止执行」？
balance是系统合约/代理回调合约的fund值；reserves是系统合约/代理回调合约里可用来调用react函数/发出回调的余额；debt是reserves耗尽后的欠款；执行之后按照实际使用扣gas,如果reserves不足，则debt大于0.
每次trigger的步骤，是先检查debt值，如果debt等于0，则先执行后扣费。debt大于0，则执行被阻断。

# 3. react() 执行回滚了，还收费吗？这对你的合约设计意味着什么？
执行回滚依然还会扣费。
设计合约时应注意：
1） 条件判断/筛选尽量要放在订阅层，尽量筛掉无关事件。判断大小等筛选只能在react中进行：react中的筛选，尽量用return，不要用revert。
2） react函数本质是在emit一个callback，来触发跨链。要把安全验证和状态变量更新放在emit回调之前。在emit之前回滚，reactive回调就不会发出；而目标链回滚，则不会引起reactive回滚


