# The rational Eichler–Shimura problem over number fields

[Main paper](ES-WeightTwo.pdf) · [Weight-one companion](WeightOne-Realization.pdf) · [Two obstructions](EichlerShimura_Zhou_Xinyi.pdf) · [中文导读](README-zh.md)

Which rational Hecke eigenvalues of parallel weight two come from an elliptic curve or a quaternionic abelian surface? These three research drafts examine the hypotheses, the geometric realization problem, and the local factors at bad primes.

**Proofs of the rational Eichler–Shimura conjecture over arbitrary totally real fields and its rational generalization over arbitrary number fields, conditional on the validity and correct classical interpretation of the relevant theorems in the anonymous&#x20;**`constantterm/gln`**&#x20;repository.**

**Status.** The main paper gives a CM construction for dihedral forms over arbitrary number fields. The general result is conditional. The companion gives a criterion for geometric realization, not a construction of all the approximations required by that criterion. The manuscripts are AI-assisted research drafts, not peer-reviewed articles or fully formalized proofs.

## Reading guide

| Manuscript | What to look for | Files |
|---|---|---|
| **Tate realization and bad Euler factors** · 17 pp. | Start on p. 2. [Theorem 1.4](ES-WeightTwo.tex#L131) gives the classical reductions; [Theorem 1.5](ES-WeightTwo.tex#L141) states the deduction from the external Lean development. | [PDF](ES-WeightTwo.pdf) · [TeX](ES-WeightTwo.tex) |
| **From 2-adic approximation to abelian varieties** · 18 pp. | Compare [Theorem 1.2](WeightOne-Realization.tex#L112) on p. 2 with [Hypothesis 9.1](WeightOne-Realization.tex#L515) on p. 15. The former handles given approximations; the latter is a sufficient input for producing them. | [PDF](WeightOne-Realization.pdf) · [TeX](WeightOne-Realization.tex) |
| **Two obstructions to an Eichler–Shimura statement** · 18 pp. | [Theorems 1.1–1.2](EichlerShimura_Zhou_Xinyi.tex#L97-L106) distinguish a boundary system from a cuspidal example with nontrivial central character. Neither is a counterexample to the target below. | [PDF](EichlerShimura_Zhou_Xinyi.pdf) · [TeX](EichlerShimura_Zhou_Xinyi.tex) |

The main paper and the obstruction paper overlap in their treatment of dihedral forms. For the additional descent criterion in terms of a singular modulus, see [§6 of the obstruction paper](EichlerShimura_Zhou_Xinyi.tex#L351-L360).

## The target

Let $K$ be a number field. Let $\pi$ be a cuspidal newform of parallel weight two, trivial central character, exact conductor $\mathfrak n$ and rational Hecke eigenvalues in the arithmetic normalization. At an unramified place set $P_v(\pi,T)=1-a_vT+q_vT^2$, where $q_v$ is the residue field size. The [target statement](ES-WeightTwo.tex#L93-L99) asks for a $K$-simple abelian variety $A/K$ of dimension $d$ with

$$
\mathfrak f_A=\mathfrak n^d,\qquad P_v(A,T)=P_v(\pi,T)^d\quad\text{at every finite place }v.
$$

The alternatives are an elliptic curve or an abelian surface with an indefinite quaternion division algebra as its endomorphism algebra over $K$. If $K$ has a real place, only the elliptic case is possible.

## What is independent of the external proof?

- **Dihedral forms.** [Theorem 5.1](ES-WeightTwo.tex#L343) gives the construction for forms with a nontrivial quadratic self-twist, including the bad factors and conductor.
- **Dimension and uniqueness.** Given potential Tate realization, [Proposition 2.3](ES-WeightTwo.tex#L188) gives the dimension and endomorphism alternatives. [Lemma 2.5](ES-WeightTwo.tex#L208) gives uniqueness up to isogeny from point counts, not existence.
- **Bad places.** [Proposition 3.4](ES-WeightTwo.tex#L276) uses a cyclic twist to isolate a single exceptional place. The implication is independent of the external development; the specified geometric functional equations are hypotheses.
- **The rank-two criterion.** The companion treats a [strongly absolutely irreducible 2-adic representation](WeightOne-Realization.tex#L86-L109) with cyclotomic determinant and integral weight-one Frobenius polynomials. It allows varying fields of definition but controls their degrees, the stable Faltings heights and the changes of lattice relative to the precision. [Proposition 8.1](WeightOne-Realization.tex#L462) treats point selection, not the existence of compatible Tate tensors.

## What remains conditional?

**Totally real fields.** [Theorem 4.1](ES-WeightTwo.tex#L315) reduces the problem to potential Tate realization at one auxiliary prime. No general Hasse–Weil functional equation is required. For non-dihedral Hilbert forms, [Corollary 10.1](WeightOne-Realization.tex#L567) reformulates the question in terms of controlled approximation. Constructing such approximations in general is the unresolved step in this independent argument. The companion identifies the [upstream gluing inputs](WeightOne-Realization.tex#L541-L564). Alternatively, [Proposition 6.5](ES-WeightTwo.tex#L502) uses the rank-two, 2-adic forward direction of `GaloisForm.sum` directly.

**Arbitrary number fields.** The main route uses [potential Tate realization](ES-WeightTwo.tex#L110) and the [geometric functional equation](ES-WeightTwo.tex#L118) for the resulting variety and one auxiliary abelian variety per exceptional place. This suffices for that argument; it is not a claim that every possible proof needs these functional equations.

## External statements and verification

The main paper uses specific parts of [`Results.weights_zero_one_iff_abelian_varieties`](https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/Results/Main.lean#L211-L221) at the pinned revision of `constantterm/gln`:

- [Matching via the quotient bijection](https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/Challenge.lean#L19305-L19341)
- [Geometric functional equation](https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/Challenge.lean#L29356-L29361)
- [Alternative Galois route for totally real fields](https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/Challenge.lean#L19287-L19303)

The companion instead examines an [internal matrix matching condition](https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/Motives/AbelianVarieties/Shtukas/Abelian/Defs.lean#L35-L57). Checking a formal derivation is distinct from verifying its interpretation in classical mathematics. See [§8 of the main paper](ES-WeightTwo.tex#L560) and [Andrew V. Sutherland’s check record](https://math.mit.edu/~drew/gln/). The full external proof export was not replayed for these drafts.

### Reproduction

All three sources use XeLaTeX with Latin Modern fonts and embedded bibliographies. From the repository root:

```sh
for paper in ES-WeightTwo WeightOne-Realization EichlerShimura_Zhou_Xinyi; do
  for pass in 1 2 3; do
    xelatex -no-shell-escape -halt-on-error "$paper.tex" || exit 1
  done
done
```

| Material | Scope |
|---|---|
| [EichlerShimuraChecks.lean](EichlerShimuraChecks.lean) | Checks the two-class operator model after the geometric calculation, a residue obstruction and rank arithmetic. Tested with Lean 4.12.0. |
| [QuotientStep.lean](QuotientStep.lean) | Checks the abstract quotient argument, not the existence of the correspondence. Tested with Lean 4.12.0. |
| [Projections.lean](Projections.lean) | Contains three projections from the external theorem. Not compiled here against the full pinned project. In an already built checkout of that project, run `lake env lean /absolute/path/to/Projections.lean`. |
| [check_sources.py](check_sources.py) | `python3 check_sources.py --online` compares six pinned files and checks the main paper’s citation ranges. Offline: `python3 check_sources.py --checkout /path/to/gln --show`. This is a text check, not a Lean verifier. |

Corrections are welcome. Please identify the manuscript, theorem or equation, and the step you would like checked.
