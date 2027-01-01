# Rational Eichler–Shimura over number fields

**Zhou Xinyi** · Research draft, 1 January 2027 · [中文说明](README-zh.md)

**[Read the paper (PDF, 29 pages)](Rational-ES.pdf)** · [XeLaTeX source](Rational-ES.tex) · [Theorem statements](Rational-ES.tex#L86-L110) · [Dependencies and limitations](Rational-ES.tex#L817-L828)

*Rational Eichler–Shimura over Arbitrary Number Fields via Geometric Reciprocity and Weight-One Realization*

> **Status.** The general existence results are deductions from explicitly stated preprint inputs. The totally real case still uses a weight-one realization assertion. No Lean theorem or interpretation of a formal specification is used as a premise in this revision. This does not make the general existence argument unconditional on the basis of established results alone. The draft is AI-assisted and has not been independently peer-reviewed.

## Problem and scope

Let $K$ be a number field and let $\pi$ be a unitary cuspidal automorphic representation of $\mathrm{GL}_2(\mathbb A_K)$ of parallel weight two, with trivial central character and exact conductor $\mathfrak n$. Assume its arithmetic Hecke traces are rational outside a finite set. We ask for a $K$-simple abelian variety $A/K$ of dimension $d$ with

$$
\mathfrak f_A=\mathfrak n^d,\qquad P_v(A,T)=P_v(\pi,T)^d\quad\text{at every finite place }v.
$$

Here $P_v(\pi,q_v^{-s})=L_v(s-1/2,\pi_v)^{-1}$. The alternatives are an elliptic curve or an abelian surface whose endomorphism algebra over $K$ is an indefinite quaternion division algebra over $\mathbb Q$. A real embedding of $K$ rules out the surface. Simplicity is over $K$, not necessarily over an algebraic closure.

| Result | What the argument uses |
| --- | --- |
| [Theorem 1.1](Rational-ES.tex#L86-L102) · arbitrary number fields | Inputs R and T below, plus classical results. Includes the local Weil–Deligne comparison with monodromy away from the coefficient prime. |
| [Theorem 1.2](Rational-ES.tex#L104-L106) · totally real fields | Classical Hilbert modular Galois representations replace R. T is still used at one coefficient prime. No odd-degree or finite discrete-series hypothesis is imposed. |
| [Theorem 1.3](Rational-ES.tex#L108-L110) · dihedral forms | A [separate construction by complex multiplication](Rational-ES.tex#L681-L788), without R or T. It includes a descent criterion in terms of a singular modulus. |

## Arguments that can be reviewed separately

- **[Common-ratio criterion, Theorem 7.1](Rational-ES.tex#L377-L420).** For an absolutely irreducible, finitely ramified plane with rational Frobenius traces almost everywhere and cyclotomic determinant, potential Tate occurrence is equivalent to matching an eigenvalue ratio on an open subgroup with one **fixed** Tate module. The criterion does not construct the comparison variety. Compare [Khare–Larsen](https://doi.org/10.5802/crmath.129) and [Paper XVII, §5](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XVII/paper.tex#L2545).
- **[One auxiliary functional equation, Theorem 9.5](Rational-ES.tex#L645-L679).** Given an abelian variety with an almost-everywhere Euler match, the specified Hasse–Weil equation for a single factor of a cyclic Weil restriction suffices to recover all exceptional polynomials and conductor exponents. The equation is a hypothesis, not an existence theorem or a full local parameter comparison.
- **[Finite precision, §8](Rational-ES.tex#L444-L557).** A determinant test and a quantitative left-inverse bound reduce the comparison to controlled approximate maps. This variant requires an explicit small-prime estimate, obtained here under Dedekind ERH. The existence of the required maps is not deduced from purity.
- **[Dihedral example, Example 10.2](Rational-ES.tex#L768-L788).** Over $\mathbb Q(\sqrt{-7})$ the calculation distinguishes level $(175)$, surface conductor $(175)^2$ and quaternion discriminant $35$. Compare [Cremona et al., §8](https://arxiv.org/abs/1907.12103v2). No first-discovery or database-identification claim is made.

## External inputs

The [precise specializations](Rational-ES.tex#L133-L157) are taken from the written *Arithmetic Tensor Curve* preprints at OpenAI commit `a2bbc6fd79ca59f967fa6599169d1e688ca75185`:

- **R:** the automorphic-to-Galois direction of [VIII, Theorem 18.1](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/VIII/paper.tex#L5814).
- **T:** the rank-two case of [XVII, Theorem 1.1](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XVII/paper.tex#L211). For non-dihedral forms the alternative in [Proposition 7.2](Rational-ES.tex#L426-L435) still requires a fixed comparison variety.

These preprint arguments have not been independently verified here. See the [source repository's status note](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/README.md). For the classical totally real input see [Barnet-Lamb–Gee–Geraghty–Taylor, Theorem 2.1.1](https://arxiv.org/abs/1010.2561v4). Related deductions with different inputs include [justin, Theorem B](https://hexagonmath.org/2612.11276v2) and [Minfeng Wu, Theorem 1](https://hexagonmath.org/2612.12506v1). This repository makes no priority claim.

## Earlier drafts and reproduction

The [v1.01 release](https://github.com/LandBoat0610/rational-eichler-shimura/releases/tag/v1.01) ([archived DOI](https://doi.org/10.5281/zenodo.25775626)) contains the [earlier main paper](ES-WeightTwo.pdf), [weight-one companion](WeightOne-Realization.pdf) and [obstructions paper](EichlerShimura_Zhou_Xinyi.pdf). The older formal-interface materials belong to those drafts, not to the present argument. The DOI above identifies the earlier release only.

Compile the current paper with a full TeX Live installation and Latin Modern fonts. The bibliography is embedded.

```sh
for pass in 1 2 3 4; do
  xelatex -no-shell-escape -halt-on-error Rational-ES.tex || exit 1
done
```

Corrections and pointers to prior work are welcome, especially for Theorems 7.1 and 9.5. Please give the version, theorem or equation number, and the first step that needs attention.
