# 数域上的有理系数 Eichler–Shimura 问题

[主论文](ES-WeightTwo.pdf) · [权一表示补充论文](WeightOne-Realization.pdf) · [两个障碍与反例](EichlerShimura_Zhou_Xinyi.pdf) · [English](README.md)

平行权重 2 的有理 Hecke 特征值在什么条件下来自椭圆曲线或四元数阿贝尔曲面？三篇研究稿分别讨论命题的假设、几何实现，以及坏素位的局部因子。

**证明状态：**主稿对任意数域上的二面体型给出不依赖匿名 Lean 项目的构造。一般情形仍是条件推导。补充稿证明的是几何实现判据，并没有独立构造出全部所需的逼近数据。文稿使用 AI 辅助撰写，未经同行评审，也没有全文形式化。

## 从哪篇读起？

| 想了解的问题 | 建议阅读 | 文件 |
|---|---|---|
| 修正后的命题能证明到哪一步？ | **主论文，17 页。** 第 2 页的[定理 1.4](ES-WeightTwo.tex#L131)是经典归约，[定理 1.5](ES-WeightTwo.tex#L141)说明如何使用外部形式证明。 | [PDF](ES-WeightTwo.pdf) · [源码](ES-WeightTwo.tex) |
| 为什么高精度逼近能推出几何实现？ | **补充论文，18 页。** 对照第 2 页的[定理 1.2](WeightOne-Realization.tex#L112)和第 15 页的[假设 9.1](WeightOne-Realization.tex#L515)，区分“给定逼近后能推出什么”和“逼近数据从哪里来”。 | [PDF](WeightOne-Realization.pdf) · [源码](WeightOne-Realization.tex) |
| 为什么要同时要求尖点性和平凡中心特征？ | **反例论文，18 页。** [定理 1.1、1.2](EichlerShimura_Zhou_Xinyi.tex#L97-L106)分别讨论边界上同调和中心特征非平凡的尖点例子。两者都不反驳下文的目标命题。 | [PDF](EichlerShimura_Zhou_Xinyi.pdf) · [源码](EichlerShimura_Zhou_Xinyi.tex) |

反例稿与主稿的二面体型部分有重叠。若关心何时得到椭圆曲线、何时得到四元数曲面，另见[反例稿第 6 节的奇异模数判据](EichlerShimura_Zhou_Xinyi.tex#L351-L360)。

## 目标命题

设 $K$ 为数域，$\pi$ 是平行权重 2、中心特征平凡、算术归一化 Hecke 特征值有理的尖点新形式，精确导子为 $\mathfrak n$。在好素位有 $P_v(\pi,T)=1-a_vT+q_vT^2$，其中 $q_v$ 是剩余域的大小。[目标命题](ES-WeightTwo.tex#L93-L99)要求存在定义在 $K$ 上的单阿贝尔簇 $A$，维数为 $d$，满足

$$
\mathfrak f_A=\mathfrak n^d,\qquad P_v(A,T)=P_v(\pi,T)^d\qquad (v\text{ finite}).
$$

预期的两种情形是椭圆曲线，或者在 $K$ 上的自同态代数为不定四元数除代数的阿贝尔曲面。若 $K$ 有实嵌入，只能是椭圆曲线。

## 哪些论证不需要外部形式证明？

- **二面体型构造。** [主稿定理 5.1](ES-WeightTwo.tex#L343) 对有非平凡二次自扭的形式给出复乘构造，包括所有有限处的 Euler 多项式和导子。
- **维数与唯一性。** [主稿命题 2.3](ES-WeightTwo.tex#L188) 从潜在 Tate 实现推出维数及自同态代数的限制。[引理 2.5](ES-WeightTwo.tex#L208) 从几乎处处的点数公式推出同源意义下的唯一性；它不保证存在性。
- **补全坏素位。** [主稿命题 3.4](ES-WeightTwo.tex#L276) 在指定的几何函数方程成立时，逐一恢复例外素位的 Euler 多项式和导子指数。证明这个蕴涵不需要外部仓库，但函数方程本身是前提。
- **二维表示的判据。** 补充稿针对[强绝对不可约、行列式为圆分特征、具有整系数纯权一 Frobenius 多项式的二维 2 进表示](WeightOne-Realization.tex#L86-L109)。逼近的阿贝尔簇可以定义在不同数域上，但定义域次数、稳定 Faltings 高度及换基代价的增长都要相对精度受控。[命题 8.1](WeightOne-Realization.tex#L462) 处理代数点的选取，不保证存在兼容的 Tate 张量。

## 一般情形还缺什么？

**全实数域。** [主稿定理 4.1](ES-WeightTwo.tex#L315) 将结论等价地归约为一个辅助素数上的潜在 Tate 实现，不用一般 Hasse–Weil 函数方程。对非二面体型，[补充稿推论 10.1](WeightOne-Realization.tex#L567) 进一步将问题表述为受控逼近的存在性。[补充稿第 9 节](WeightOne-Realization.tex#L541-L564) 说明哪些拼接与正性估计仍引用匿名仓库。另一条路线是[主稿命题 6.5](ES-WeightTwo.tex#L502)，直接使用外部 `GaloisForm.sum` 在二维、辅助素数为 2 时的正向蕴涵。两条路线不要求同时成立。

**任意数域。** 主稿的一般路线使用[潜在 Tate 实现](ES-WeightTwo.tex#L110)，并要求所得阿贝尔簇及每个例外素位对应的一个辅助阿贝尔簇满足[指定的几何函数方程](ES-WeightTwo.tex#L118)。这是这条路线的充分条件，不表示其他证明也必须使用同样的函数方程。

## 核对材料

主稿引用 [constantterm/gln 固定版本的总定理](https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/Results/Main.lean#L211-L221)，补充稿考察其内部的[矩阵匹配条件](https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/Motives/AbelianVarieties/Shtukas/Abelian/Defs.lean#L35-L57)。形式证明通过内核检查与自然语言解释正确是两个不同问题。见[主稿第 8 节](ES-WeightTwo.tex#L560)及 [Sutherland 的公开复核记录](https://math.mit.edu/~drew/gln/)。此处没有重新核验完整的上游证明导出。

- [反例稿独立检查](EichlerShimuraChecks.lean) 和 [主稿商集引理](QuotientStep.lean) 用 Lean 4.12.0 单独检查。前者仅涉及二元类群算子模型、模 3 矛盾和秩的算术推论；后者仅涉及抽象商集论证。
- [三个投影项](Projections.lean) 依赖完整上游项目，此处未在该项目中编译。
- [文本核对脚本](check_sources.py) 检查六份固定文件及主稿引用行号，不检查证明项。三篇稿件的排版与复核命令见[英文说明](README.md#reproduction)。

欢迎指出问题。反馈时请附上稿件名称、定理或公式编号，以及希望核查的具体步骤。
