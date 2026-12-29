# The rational Eichler–Shimura problem over number fields

**Tate realization and bad Euler factors** · Zhou Xinyi · Research draft, 30 December 2026

[Read the paper (PDF)](ES-WeightTwo.pdf) · [XeLaTeX source](ES-WeightTwo.tex) · [中文说明](README-zh.md)

This paper studies cuspidal newforms of parallel weight two with trivial central character and rational Hecke eigenvalues. It separates two questions: how to find an abelian variety, and how to recover its Euler factors and conductor at the exceptional places.

**Status.** The manuscript gives a proof for dihedral forms over arbitrary number fields without using `constantterm/gln`. The general result is a conditional deduction from specific statements in that external Lean development, not a claim of an independent unconditional proof or a complete Lean formalization. The manuscript is AI-assisted and has not been peer reviewed.

## The question

Let $\pi$ have exact conductor $\mathfrak n$ over $K$. At an unramified place set $P_v(\pi,T)=1-a_vT+q_vT^2$ in the arithmetic normalization. The target is a $K$-simple abelian variety $A/K$ of dimension $d$ satisfying

$$
\mathfrak f_A=\mathfrak n^d,\qquad P_v(A,T)=P_v(\pi,T)^d
\quad\text{for every finite place }v.
$$

The alternatives are an elliptic curve or an abelian surface whose endomorphism algebra over $K$ is an indefinite quaternion division algebra over $\mathbb Q$. If $K$ has a real place, only the elliptic case is possible.

## What is proved, and under which assumptions?

| Where to read | Result in the manuscript |
|---|---|
| [Proposition 2.3](ES-WeightTwo.tex#L188) and [Lemma 2.5](ES-WeightTwo.tex#L208) | A potential Tate realization gives the dimension and endomorphism alternatives. Almost-everywhere point counts determine a simple solution up to $K$-isogeny, if one exists. |
| [Proposition 3.4](ES-WeightTwo.tex#L276) | Given agreement at almost all places and the specified geometric functional equations, a cyclic twist isolates a single exceptional place and recovers its Euler polynomial and conductor exponent. |
| [Theorem 4.1](ES-WeightTwo.tex#L315) | Over a totally real field, the target is **equivalent** to potential Tate realization for one auxiliary prime. No general Hasse–Weil functional equation is needed. |
| [Theorem 5.1](ES-WeightTwo.tex#L343) | The dihedral case, i.e. a nontrivial quadratic self-twist, is treated by a CM construction over the inducing field and restriction of scalars. |
| [Theorem 1.5](ES-WeightTwo.tex#L141) and [Sections 6–7](ES-WeightTwo.tex#L409) | The general conditional result and the proposed translation of the external formal statements into classical mathematics. |

The [two hypotheses of the reduction](ES-WeightTwo.tex#L110) are weaker than the external statements used to supply them:

1. **Potential Tate realization.** For some auxiliary prime, there exists an absolutely irreducible two-dimensional Galois representation with Frobenius polynomials $X^2-a_vX+q_v$ almost everywhere that admits a nonzero equivariant map, after some finite extension, into the Tate module of an abelian variety. The matching projection supplies such a representation and map. Existence of an abstract Galois representation alone is not enough.
2. **Geometric functional equations.** The argument for arbitrary fields uses the functional equation with the actual geometric Euler factors and conductor for the resulting variety and one auxiliary abelian variety per exceptional place. The external Hasse–Weil statement for every abelian variety is stronger than needed.

For a totally real field, the first input alone suffices. [Proposition 6.5](ES-WeightTwo.tex#L502) gives an **alternative**, not a third simultaneous assumption: apply the rank-two, 2-adic forward direction of `GaloisForm.sum` to the classical Hilbert modular Galois representation. The step from integral pure weight-one Frobenius data to a Tate constituent still uses the external development.

## External statements and verification

The [upstream theorem](https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/Results/Main.lean#L211-L221) is `Results.weights_zero_one_iff_abelian_varieties`. The paper uses the following parts of its statement:

- [Matching via the quotient bijection](https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/Challenge.lean#L19305-L19341)
- [The geometric functional equation](https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/Challenge.lean#L29356-L29361)
- [The alternative Galois route for totally real fields](https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/Challenge.lean#L19287-L19303)

[Section 8](ES-WeightTwo.tex#L560) identifies the pinned source and the [independent check record maintained by Andrew V. Sutherland](https://math.mit.edu/~drew/gln/). Checking a formal derivation is different from verifying its interpretation as a classical theorem. The latter is argued in prose here. The full upstream proof export was not replayed for this draft.

### Reproduction

Run XeLaTeX three times to refresh cross-references. The paper has an embedded bibliography and uses Latin Modern fonts.

```sh
xelatex -no-shell-escape ES-WeightTwo.tex
```

- [QuotientStep.lean](QuotientStep.lean) checks only the elementary quotient argument in §6. It was checked separately with Lean 4.12.0: `lean QuotientStep.lean`.
- [Projections.lean](Projections.lean) contains source-level projection terms for the external project. It has **not** been compiled against the full pinned project here. In an already built checkout of that project, use `lake env lean /absolute/path/to/Projections.lean`. This is not a formal proof of the paper.
- [check_sources.py](check_sources.py) compares six pinned files, declaration text and source line ranges. Run `python3 check_sources.py --online` or `python3 check_sources.py --checkout /path/to/gln --show`. It does not check Lean proof terms.

Corrections are welcome. Please identify a proposition, equation or source line and explain which implication needs revision.
