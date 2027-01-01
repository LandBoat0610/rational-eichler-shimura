# 数域上的有理 Eichler–Shimura 问题

**Zhou Xinyi** · 2027 年 1 月 1 日研究稿 · [English](README.md)

**[英文论文（PDF，29 页）](Rational-ES.pdf)** · [可编译源码](Rational-ES.tex) · [主定理](Rational-ES.tex#L86-L110) · [核验边界](Rational-ES.tex#L817-L828)

> 本稿不把 Lean 定理或形式化语义解释作为证明前提。但一般存在性仍依赖明确列出的自然语言预印本定理，**并非仅用学界已确立的结果就无条件解决了一般猜想**。本稿由 AI 辅助研究和撰写，尚未经独立同行评审。

## 哪些结论依赖哪些输入？

设 $K$ 为数域，$\pi$ 为平行权二、平凡中心特征、精确导子 $\mathfrak n$ 的酉尖点自守表示，几乎处处的算术 Hecke 迹有理。目标是找到 $K$ 上单的阿贝尔簇 $A/K$，设 $d=\dim A$，使

$$
\mathfrak f_A=\mathfrak n^d,\qquad P_v(A,T)=P_v(\pi,T)^d\quad(v\text{ 为任意有限处}).
$$

这里 $P_v(\pi,q_v^{-s})=L_v(s-1/2,\pi_v)^{-1}$。可能性为椭圆曲线或在 $K$ 上具有不定有理四元数除代数的阿贝尔曲面。只要 $K$ 有一个实嵌入，就能排除曲面；这一步本身不保证存在性。

- **[定理 1.1：任意数域](Rational-ES.tex#L86-L102)。** 采用 [VIII 定理 18.1](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/VIII/paper.tex#L5814) 的自守到 Galois 方向（R），以及 [XVII 定理 1.1](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XVII/paper.tex#L211) 的二维实现部分（T）。
- **[定理 1.2：任意全实数域](Rational-ES.tex#L352-L375)。** 经典 Hilbert 模形式理论替代 R。仍用一次 T，使相应的二维表示出现在真正的阿贝尔簇的 Tate 模中。若已给定潜在出现，则无需 T 即可完成剩余推导。
- **[定理 1.3：二面体型](Rational-ES.tex#L681-L788)。** 用复乘和下降给出不依赖 R、T 的构造，包括坏处、导子和奇异模数判据。

## 建议优先核查

1. **[定理 7.1](Rational-ES.tex#L377-L420)：公共特征值比值。** 在文中二维条件下，一个固定 Tate 模在某开子群上逐元素提供公共比值，等价于潜在出现。该判据本身不需要 ATC，但不构造这个固定簇。参见 [Khare–Larsen](https://doi.org/10.5802/crmath.129)。
2. **[定理 9.5](Rational-ES.tex#L645-L679)：一条辅助几何函数方程。** 已有几乎处处 Euler 匹配后，利用一个循环扩张中不同有理特征轨道的重数，从一个特制辅助簇的函数方程分别恢复全部坏处因子和导子指数。此处的函数方程是前提，不能换成任意一条方程。
3. **[第 8 节](Rational-ES.tex#L444-L557)：有限精度充分条件。** 用行列式检验和定量左逆估计削弱所需近似映射的条件。仍要求受控的几何数据；变域小素位估计在稿中使用 Dedekind ERH。
4. **[例 10.2](Rational-ES.tex#L768-L788)：显式核算。** 在 $\mathbb Q(\sqrt{-7})$ 上区分自守导子 $(175)$、曲面导子 $(175)^2$、四元数判别式 $35$。相关 CM 现象见 [Cremona 等，第 8 节](https://arxiv.org/abs/1907.12103v2)，不声称首例。

本稿未独立复核所有上游证明；见 [OpenAI 的版本说明](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/README.md)。相关研究还包括 [justin](https://hexagonmath.org/2612.11276v2) 和 [Minfeng Wu](https://hexagonmath.org/2612.12506v1)。本稿不主张首创或学术优先权。

## 旧稿与反馈

[v1.01](https://github.com/LandBoat0610/rational-eichler-shimura/releases/tag/v1.01) 对应[旧版 DOI](https://doi.org/10.5281/zenodo.25775626)，包含[旧主稿](ES-WeightTwo.pdf)、[权一补充稿](WeightOne-Realization.pdf)和[反例稿](EichlerShimura_Zhou_Xinyi.pdf)。旧版的形式化接口不是本次研究稿的前提。

编译命令见[英文说明](README.md#earlier-drafts-and-reproduction)。欢迎提供证明纠错、反例或既有文献线索；请注明版本、定理号和具体步骤。
