# Recovering the nine observations from the abstract curve

Throughout, work at the geometric generic point in characteristic zero. Write
$B=M_{0,9}$ for ordered distinct observations modulo common projectivity, and
$\rho$ for reversal. Let $C_x$ be the first-axis plane curve and $X_x$ its
smooth projective normalization. Write $\pi:X_x\to C_x\subset\mathbf P^2$
and $L=\pi^*\mathcal O(1)$.

**Theorem.** The plane net is the unique basepoint-free $g^2_{56}$ up to
target projectivity. The classifying map $B\dashrightarrow M_{321}$ has
generic degree two onto its image. It identifies exactly the two orders
$x$ and $\rho x$ on a dense open. In particular the variation is six, and
$B/\langle\rho\rangle$ is birational to the image.

**Inputs.** The paths below refer to the preceding *Nine-term rigidity*
archive. We use the singularities in Sections 3–7 of
`focus/genus-321.typ`, the degree-47 adjoint rank in
`focus/sections/ADJOINTS.md`, and the syzygy dichotomy in Sections 1–2 of
`depth/aut/RIGIDITY.md` with its stated inputs. The new argument below
eliminates the remaining alternative for every net. It does not classify
all degree-49 pencils.

## 1. A separation lemma for the adjoints

Write $X=X_x$. Let $J$ be the ideal of the adjoint scheme of length 1164
on the plane. At each proper singularity of multiplicity $r$ it imposes
vanishing to order $r-1$, with one further directional condition at each
of the two tacnodes. The cusp with a transverse branch has multiplicity
three and needs no additional condition. The earlier rank 1164 in degree
47 gives $H^1(J(47))=0$. Restricting successively to any line missing
the scheme gives $H^1(J(a))=0$ for $a\ge47$.

For every line $\ell$ its intersection with the adjoint scheme has length
$t\le40$. Indeed, if $r_i$ are the multiplicities of the proper singular
points on the line, then $\sum r_i\le56$ by Bézout. The sum of $r-2$
over all proper singularities is $28$. At least two of the four centres
of multiplicity six or seven miss $\ell$, since they form a projective
frame. Hence $\sum(r_i-2)\le20$. Allowing both extra directions gives

$$
t\ \le\ \sum(r_i-1)+2\ \le\ (56+20)/2+2=40.
$$

**Claim.** For $0\le m\le5$, the global sections of $J(48+m)$ map
onto those of any sheaf quotient $T$ of length at most $2m+2$.

First suppose $\ell T=0$ for a linear form $\ell$. Restriction to the
line is onto on sections by the vanishing in degree $47+m$. The
restriction of $J(48+m)$ to the line modulo its finite torsion is
$\mathcal O_\ell(48+m-t)$, of degree at least $8+m$. In the kernel of
its original restriction onto $T$, the torsion-free part is thus a line
bundle of degree at least $8+m-(2m+2)\ge-1$. Its first cohomology
vanishes, and so does that of the finite torsion. This proves the claim
for quotients killed by a line.

Every sheaf of length one or two is killed by some line. For two distinct
support points take their joining line. At a single point the maximal
ideal either kills the module or has one-dimensional image and kills
that image. In the latter case a nonzero linear form through the point
kills the module, since two independent local linear forms act through
maps between the same two one-dimensional spaces. This proves $m=0$.

If $m>0$ and the length is at least two, choose a length-two quotient
and a line killing this quotient. Write $\ell T$ for the image of
$T(-1)\xrightarrow{\ell}T$. Then $T/\ell T$ has length at least two
and is handled by the line argument. The kernel $\ell T$ is a quotient
of $J(47+m)$ of length at most $2m$, so its sections lift by induction.
Multiply those lifts by $\ell$ to correct the first lift. This proves
the claim, including quotients supported on nonreduced schemes.

Let $\sigma:S\to\mathbf P^2$ be the point blowups making the strict
transform $X$ smooth. The adjunction exact sequence on $S$ yields a
surjection

$$
J(53)\longrightarrow\pi_*\omega_X.
$$

Indeed the middle term $\sigma_*\omega_S(X)$ is $J(53)$ by the adjoint
conditions, and $R^1\sigma_*\omega_S=0$. For the latter vanishing use
successive point blowups, the canonical bundle formula, the vanishing
of the first higher direct image of the structure sheaf under a point
blowup and $H^1(\mathbf P^1,\mathcal O(-1))=0$ on the exceptional line.

Twist by $-k$ and restrict to any effective divisor $D$ on $X$. Finiteness
of $\pi$ gives a quotient of $J(53-k)$ of length $\deg D$ on the plane,
even above singularities. Applying the claim with $m=5-k$ proves that
$K_X-kL$ separates all divisors of degree at most $12-2k$ for
$0\le k\le5$. Riemann–Roch gives the equivalent formula

$$
h^0(kL+D)=h^0(kL)\qquad (0\le k\le5,\quad0\le\deg D\le12-2k).
$$

## 2. Uniqueness of the plane net

The earlier syzygy dichotomy says that a basepoint-free net of degree 56
either gives $\pi$ up to target coordinates or contains a subpencil whose
moving part is projection from a sevenfold point. In the latter case the
line bundle of the net is

$$
M=L-D+D',
$$

where $D$ is the divisor of the seven branches above the centre and
$D'$ is effective of degree seven. Cancel their common part to write
$M=L+E'-E$ for disjoint effective divisors of equal degree at most seven.
The lemma with $k=1$ and completeness of the plane series give
$h^0(L+E')=h^0(L)=3$. Every section therefore has $E'$ as a fixed
divisor. If $E$ is nonempty, basepoint-freeness of $L$ forces
$h^0(M)\le2$. Hence $E=E'=0$, so $M=L$ and the net is complete.
Any isomorphism of two general normalizations now induces a projectivity
of their plane models.

## 3. Recovering labels from plane singularities

In the dual three-space of the plane write

$$
U_i=\frac{(1,x_i+x_{i+1},x_ix_{i+1})}{x_{i+1}-x_i},\qquad 0\le i<8.
$$

The centre $P_{ijk}$ is the intersection of $U_i-U_j=0$ and
$U_k-U_j=0$ in the plane. The following centres are recognizable up to
permutations inside each row of the table.

| Plane singularity | Labels |
|---|---|
| Ordinary triple | 012, 567, 136, 146 |
| Ordinary quadruple | 123, 456 |
| Ordinary sevenfold | 234, 345 |
| Ordinary sixfold | 135, 246 |
| Cusp and transverse smooth branch | 147, 036 |
| Tacnode | 035, 247 |

The other ordinary nodes are not needed. For each of the
$4!\,2^5=768$ labellings, solve for eight unknown covectors $V_i$ subject to

$$
(V_i-V_j)(P_{ijk})=(V_k-V_j)(P_{ijk})=0.
$$

Set $V_0=0$ to remove common translation. This gives 28 linear equations
on 21 unknowns. The certificate `verify_variation.py` evaluates all
matrices at the earlier row modulo 100003. It finds rank 21 for 766
labellings, and rank 20 for the identity and simultaneous reversal
$i\mapsto7-i$ only. The same script checks all four frame determinants.
Every nonzero minor here gives a nonzero rational function in
characteristic zero, since all denominators are units in the test.
For the two surviving labellings the common upper bound 20 follows
identically from the nonzero solution given by the actual covectors,
in either order, after translation. Ranks are invariant under common
plane projectivity and rescalings of point representatives.

Consequently the covectors are determined up to common translation,
nonzero scalar, linear change of plane coordinates, and reversal.

## 4. Recovering the conic and the row

In original coordinates the quadratic form $Q(u,v,w)=v^2-4uw$ obeys

$$
Q(U_i)=1,\qquad Q(U_{i+1}-U_i)=4.
$$

The second equality follows by expanding $Q(U_{i+1}+U_i)=0$. The
seven evaluations on differences have rank six on the space of
quadratic forms, by the same modular certificate. Thus given a choice
of recovered covectors $V_i$, the equations
$Q'(V_{i+1}-V_i)=4$ determine the transported quadratic form uniquely.
Existence and nondegeneracy follow from the actual configuration,
including the inverse square of the scalar used to choose the solution.

There is a unique translation $b$ with $Q'(V_i+b)=1$ for every $i$.
Subtracting successive equations gives a linear system in $b$ of rank
three, since the successive differences span the three-space and $Q'$
is nondegenerate. Existence again follows from the actual covectors.

On the projective conic $Q'=0$, the polar line of each $V_i+b$ cuts
out the unordered pair of consecutive observations. Indeed, in original
coordinates the pairing of $U_i$ with $(1,2t,t^2)$ is

$$
-2(t-x_i)(t-x_{i+1})/(x_{i+1}-x_i).
$$

Successive pairs meet in one label, fixing the internal observations
and then the endpoints. Parametrizations of the smooth conic differ
only by a common projectivity of the original line. This recovers the
ordered row up to reversal.

Reversal actually preserves the class of the curve. The first covectors
are reversed and negated, the lower row equation is invariant under
common projectivities and reversal, and a reversed projective orbit is
an orbit of the inverse projectivity. A common projectivity of the
observations acts by transport of the first quadratic vector field and
induces a linear transformation of the plane. These identities hold on
dense opens and hence on closures. Generic reversal is distinct in $B$,
as seen by comparing the cross-ratios of the first and last four entries.

All rank conditions used above are open. The preceding generic
geometric inputs persist after shrinking the base, by spreading out
the smooth projective models, their plane maps and the singularity
data. Alternatively the proof applies directly to geometric generic
points over the image, since a general isomorphic partner satisfies
the same conditions. The generic fibre of the classifying map then
consists of exactly two points. Characteristic zero gives separability,
proving the theorem.

## 5. What follows for ordered pairs

Write $\mathcal X\to B$ for the smooth family on a sufficiently small
open and $Z_0$ for the dominant ordered double fibre product up to
birational equivalence. By the earlier result $\operatorname{Aut}(X)=1$,
the map from the off-diagonal locus of $Z_0$ to $M_{321,2}$ has generic
degree two onto its image. For a general target curve there are exactly
two rows, and each isomorphism carrying the ordered marks is unique
whenever it exists. Both orders occur by reversal. Thus the reversal
quotient is birational to that eight-dimensional image.

Theorem 0.2 of Dan Abramovich,
[A high fibered power of a family of varieties of general type dominates a variety of general type](https://arxiv.org/pdf/alg-geom/9604024#page=1),
applies to the smooth family after shrinking, since the fibre is a
curve of genus 321 and the variation equals the base dimension. Hence
some fibre power $\mathcal X^n_B$ is of general type. The single total
space is dominated by the rational generating parameters after
normalization of the observation row, so $n=1$ is impossible. The
theorem supplies no bound forcing $n=2$. General type of $Z_0$ and
arithmetic thinness of unrestricted competitors remain separate
questions.

## Reproduction

Run `python -B verify_variation.py` in this directory with assertions
enabled. Only the Python standard library is needed. The script checks
the new finite ranks and incidences. The adjoint, genus and syzygy
inputs have their own certificates in the earlier archive.
