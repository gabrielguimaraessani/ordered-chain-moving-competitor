# Eliminating double-root reductions at every valuation

The first-correction sieve leaves candidates where the relevant first derivatives all vanish. A valuation chosen separately for each putative lift gives further necessary conditions without fixing its precision. Here is a filter for the depth-four, thirteen-entry examples. It acts on the third axis, whose input row W has eleven entries and output V is a projective orbit of length ten. The prime is 19. Every assertion of exclusion concerns a hypothetical generic-chart 19-adic competitor, including one with bad reduction. A surviving path is only a candidate.

## 1. Coordinates at a double root

Suppose the third primitive axis reduces to a double root. If c is a unit, set c=1 and translate W by b. Otherwise a is a unit, set a=1, apply W ↦ −1/W and then translate by −b. Both substitutions preserve the polarized output V when the vector field is transported. The new field is W²−s with s=b²−ac in the chosen normalization and s divisible by 19. Use the existing scan's affine values for the terminal row. In either chart the input residues are computed by centered() in scale.py. At an infinite input its reciprocal is zero.

Write v for the 19-adic valuation and let I be the positions where V reduces to zero. Suppose I is nonempty. Set h=min v(V_i) over I and d=v(s). Assume the exact coefficients and entries are generic so h,d are finite. We use only the leading residues

    f_i = (V_i / 19^h) mod 19      for i in I.

These values are not all zero. The row consisting of these values on I and infinity elsewhere must be an allowed orbit reduction, since the projective change acts on every terminal value. This is exactly the orbit test in ALTERNATIVE.md, applied again at the unknown magnification h. All admissible f up to common nonzero scaling are enumerated by full_vectors(). Translate and scale each nonconstant finite part to begin with zero and have first differing entry one, then restore all translations modulo overall scaling. A constant nonzero part has one representative. No prescribed upper bound on h is needed.

## 2. Endpoint equations

Use consecutive positions i,j at which W has nonzero reduction, allowing infinity. Put J=I∩[i,j), m=|J| and

    u = 1/W_i − 1/W_j − Σ_{i≤k<j, k∉I} 1/V_k     modulo 19.

The transfer sending W_k to W_(k+1) has matrix

    V_k Id + E,      E = [[0,−s],[−1,0]],      E² = s Id.

For k outside I divide by the unit or pole V_k and obtain Id + E/V_k. These matrices commute. Their product over the outside positions has form C Id + D E with C≡1 and D≡Σ 1/V_k modulo 19. The product over J is A Id + B E, where

    A = Σ_{S⊆J even} s^(|S|/2) ∏_{k∈J∖S} V_k,
    B = Σ_{S⊆J odd} s^((|S|−1)/2) ∏_{k∈J∖S} V_k.

With U=1/W_i, T=1/W_j, both integral, the endpoint equation is exactly

    A [C(U−T)−D(1−sUT)] = B [C(1−sUT)−sD(U−T)].

The first bracket reduces to u and the second to 1. Thus for m=0 we require u=0. For m>0 there are two cases.

### d < 2h

If m is odd, B has unique term of smallest valuation s^((m−1)/2) while A has strictly higher valuation. This is impossible. For m=2t, A/s^t ≡ 1. The leading part of B is s^(t−1) Σ V_k, and terms with three or more V factors have strictly higher order than (t−1)d+h. If d<h this requires u=0 on every gap. Otherwise

    Σ_{k∈J} f_k = λ u,

with the same λ on every gap. Here λ is the reduction of s/19^h if d=h and zero if d>h. Overall scaling of f merely changes the scalar. The all-even case with all u zero is retained without further tests.

### d ≥ 2h

Put c₀=(s/19^(2h)) mod 19. Then A is divisible by 19^(mh) and B by 19^((m−1)h). Since h>0 the latter quotient must vanish modulo 19. Its reduction is the E coefficient in the product of f_k Id + E over J, now using E²=c₀ Id. Starting from (1,0), each index k updates the coefficients by

    (a,b) ↦ (a f_k + c₀ b, a + b f_k).

Test all 19 values of the same c₀ on every gap. Scaling f rescales c₀ by the square of that scale, so normalization is harmless.

## 3. An inexpensive first pass

A root residue at an isolated position i between two nonzero neighbours gives just two collapsed edges. For every such i form the entry u_i=1/W_(i−1)−1/W_(i+1). The vectors of f_(i−1)+f_i must satisfy the same proportionality test or all sums must vanish, except when every u_i=0. Since f is an affine change of a normalized direction, a necessary condition for nonconstant f is that the vector of corresponding sums of normalized directions is in the span of the u vector and the all-ones vector. If u varies, constant nonzero f cannot qualify. This proves linear(). The full test includes these gaps. The replay checks the same set is obtained without the inexpensive first pass.

## 4. Scope

The orbit sieve at the unknown leading scale and the earlier jet tests are separate necessary conditions. No compatibility across all their chosen witnesses is asserted. The new test ignores split or nonsplit simple-root reductions and some further restrictions on leading digits. Counts cannot be used as counts of local points.

Run python -B replay_obstruction.py in this folder with Python 3.12 and GNU g++ (C++17). The files scan.cpp, cases.json and jet.py are the prior finite tests. ALTERNATIVE.md and JET.md record their justification. The program recompiles and regenerates its input tables in a temporary directory. Use a list of indices as command arguments for a subset, for example python -B replay_obstruction.py 7.


## 5. Results

Each cell counts surviving paths followed by distinct first axes in that case. The first column of counts is the previous first-correction result. The last two columns use the necessary conditions above. These cases were selected for exact tests, not statistical estimation.

| Case | After first corrections | Isolated roots | All gaps |
|---|---|---|---|
| 0 | 3511 / 197 | 3192 / 135 | 3092 / 116 |
| 1 | 6425 / 223 | 6046 / 145 | 5764 / 126 |
| 2 | 3196 / 211 | 2514 / 132 | 2417 / 111 |
| 3 | 4658 / 199 | 4127 / 132 | 3963 / 114 |
| 4 | 2934 / 214 | 2360 / 142 | 2082 / 131 |
| 5 | 5567 / 216 | 5037 / 140 | 4415 / 126 |
| 6 | 4282 / 206 | 3721 / 131 | 3515 / 109 |
| 7 | 2111 / 198 | 1305 / 132 | 1202 / 113 |
| 8 | 3830 / 204 | 3225 / 141 | 2305 / 126 |
| Sum | 36514 / 1868 | 31527 / 1230 | 28755 / 1072 |
The sums count case-specific paths and axes. Each known simple path in cases 1–8 survives. No conclusion of local uniqueness follows.
