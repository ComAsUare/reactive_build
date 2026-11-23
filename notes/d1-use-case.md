案例uniswap hook hackason的lambda：流动性提供者的对冲响应式合约调用。
# 1.  监听哪条链、哪个合约的什么事件？
 监听unichain链。为了对冲lvr损失(loss versus rebalancing)，对冲衍生品往往在另一个链上，比如perps交易平台hyperliquid。reactive合约就需要部署在reactive network上，监听uniswap链。
 监听事件包括：
 1. v4池子的 pool manager swap事件(Uniswap v4 采用单例 PoolManager 架构，改变状态的交易会触发 Swap 事件)
 2. v3 / v2池子的swap或 syc事件。
 本质上是监听池内代币对价格/头寸/储备的变化，来判断lp敞口相对对冲仓位的差值(delta)

# 2. 满足什么条件时触发？
在池子里的储备量变化达到阈值的时候触发，比如v4池子中的poolmanager swap,同时满足交易量不为0，池子状态存在，hook逻辑成功执行（如果配置了hook）等条件

# 3.在哪条链做什么动作？
hyperliquid链上执行衍生品对冲操作（例如开立/调整与 LP 敞口方向相反的永续合约仓位，使组合维持近似 Delta 中性））

# 4. 如果不用 Reactive，你要怎么做（自己跑机器人？手动？）——Reactive 让它简单在哪里，代价是什么？
uniswap hook本身没有跨链能力；如果不用reactive需要自己部署自动化机器人监测交易池储备变化，以及机器人触发跨链购买对冲衍生品；
reactive免去了自动化机器人部署的成本和中心化风险。且在交易量稀疏的情况下，无需维持自动化机器人/脚本即可触发对冲。
代价是跨链操作带来的延迟，对快速波动反应不够及时。以及需要在两条链上同时管理资金，造成资金的割裂。



# 参考：
reactive文档：
https://blog.reactive.network/reactive-contracts-uniswap-hooks-the-first-wave-from-the-uhi9-hookathon/
