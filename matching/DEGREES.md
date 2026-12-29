# Triple degrees and recovery from any four top cross ratios

This addendum uses the coordinates of `SHAPES.md`. It improves the upper bound there.

**Theorem.** Fix a generic lower shape $u\in S$. For the map from $(\iota,\alpha,s)$ to any three of the six top cross ratios, the generic degree depends on the two gaps between the selected indices. The order of the gaps is immaterial.

| Gaps | Degree | Number of triples |
|---|---:|---:|
| 1,1 | 3 | 4 |
| 1,2 | 7 | 6 |
| 1,3 or 1,4 | 8 | 6 |
| 2,2 | 14 | 2 |
| 2,3 | 15 | 2 |

Any fourth distinct cross ratio separates the solutions generically. Thus any four coordinates and the prescribed lower shape give birational recovery on the compatible locus. For the ordered matching projection of `SHAPES.md` these degrees give

$$
 5\le \deg\rho\le1376.
$$

The recovery statement requires knowledge of the lower shape. It does not establish rational uniqueness from the top observations alone.

## 1. Elimination and a pole count in characteristic zero

Use $t=\iota$, $e_j=1/(u_j-t)$, $z=2\alpha$ and $w=\alpha^2-s$. Fix a triple $I$ and independent target values $y_i$ for $i\in I$. Put

$$
 L_i=y_i(e_{i-1}+2e_i+e_{i+1})-e_i,\qquad
 H_i=y_i(e_{i-1}+e_i)(e_i+e_{i+1})-e_i^2.
$$

The three equations become $w=y_i Z+L_i z+H_i$ with $Z=z^2$. Temporarily regard $Z$ as independent. Write $[a,b,c]$ for the determinant of three columns indexed by $I$, and $1$ for the ones column. Define

$$
 A=[1,y,L],\quad B=-[1,y,H],\quad C=-[1,H,L],\quad W=[H,y,L].
$$

When $A\ne0$, Cramer's rule gives $(z,Z,w)=(B,C,W)/A$. Thus the remaining equation is

$$
 F(t)=B^2-AC=0.
$$

The witnesses below establish dominance and nonvanishing of $A$ on the generic source. Its proper zero set cannot contribute to a generic fibre of the triple map. Each acceptable finite $t$ then yields at most one solution.

At a center $u_j$, $j\in I$, the orders of poles of $A,B,C$ are at most $1,2,3$, respectively. Thus $F$ has pole order at most four. If both neighbors of $j$ belong to $I$, this bound improves to three. Indeed $F$ is homogeneous of degree four in all the $e$'s. To evaluate the degree-four coefficient in $e_j$, set $e_j=1$ and the others zero. The equations then have $z=-1$, $Z=1$, $w=0$ as a solution. This forces $B^2-AC=0$ by the determinant identities, even in a singular linear system.

Outside $I$, let $m_j$ count how many of $j-1,j+1$ are in $I$. For $m_j=0$ there is no pole. For $m_j=1$ only one row in the determinants can have a pole, and it is simple, giving order at most two for $F$. For $m_j=2$, $A,B$ still have at most simple poles and $C$ at most a double pole, giving order at most three.

At infinity $F$ vanishes to order at least eight. Indeed replacing $e$ by $\lambda e+\mu$ transforms $L$ to $\lambda L+\mu(4y-1)$ and $H$ to $\lambda^2H+2\lambda\mu L+\mu^2(4y-1)$. The determinant formulas then give $F\mapsto\lambda^4 F$. Taking $\lambda=t^2$, $\mu=t$ makes every $\lambda e_j+\mu$ bounded at infinity.

The total number of finite zeros counted with multiplicity is therefore at most

$$
 4+\sum_{j\notin I,\ m_j>0}(1+m_j)-\mathbf 1_{\max I-\min I=2}.
$$

Here $0\le j\le7$. Nonvanishing of the rational function also follows from the explicit modular witnesses in Section 3.

## 2. Four unavoidable extraneous zeros for triples with adjacency

If $i,i+1\in I$, set $z=-e_i-e_{i+1}$ and $s=(e_i-e_{i+1})^2/4$. At both selected indices the cross-ratio numerator and denominator vanish. The cleared equations hold identically for those two targets. At the remaining index $k$ the equation becomes

$$
 y_k=\frac{(e_k-e_i)(e_k-e_{i+1})}
 {(e_{k-1}+e_k-e_i-e_{i+1})(e_{k+1}+e_k-e_i-e_{i+1})}.
$$

If $k$ is separated from the pair, this rational function of $t$ has degree four. With $d_j=u_j-t$, its cleared numerator is a nonzero constant times $d_{k-1}d_{k+1}d_i d_{i+1}$, and the denominator is a product of two polynomials of degree at most two. The product is nonzero at the four numerator roots for generic $u$. For example at $u_{k-1}$ the second factor is a nontrivial condition on the five entries involved. Such genericity holds also on the lower model. Alternatively the explicit row in Section 3 certifies all required coprimalities modulo the indicated prime.

If $k$ is next to the pair, one difference cancels and the degree is two. For example $k=i-1$ gives $(e_k-e_i)/(e_{k-1}+e_k-e_i-e_{i+1})$. Clearing fractions gives a quadratic numerator and denominator of degree at most two, coprime by distinctness. The other case follows by reversal.

For independent generic targets, these roots are distinct and avoid all poles of the entries. They are zeros of $F$ because the cleared system has a solution with $Z=z^2$. No such root can give a regular solution with $A\ne0$, by uniqueness in the linear system. A consecutive triple contributes two pairs of two extraneous roots each. The sets are disjoint because the two rational equations involve independent targets. A triple with just one adjacent pair contributes four roots. Subtracting four whenever there is adjacency gives the stated upper bounds.

## 3. Equality and separation by a fourth coordinate

Run `python verify_degrees.py` next to `verify_shapes.py`. The test uses prime 100003, lower parameters $(37,17,34,0,4,23,41)$ and targets $(17,8,37,23,29,11)$. For each triple the code multiplies its linear-system rows by $d_{i-1}d_i^2 d_{i+1}$ before forming determinants. It discards all factors supported on poles, $A=0$, vanishing discriminant, vanishing cross-ratio denominators or vanishing numerators. The remaining polynomial is squarefree and has degree equal to the analytic upper bound in each case. Cramer's substitutions are checked in its quotient ring.

Each such simple root over a finite extension of the residue field lifts over an unramified extension of the corresponding local field, then formally with all lower parameters and targets independently varying. The units just checked remain units. This proves dominance, nonvanishing of $A$ on a dense open, and at least the indicated number of distinct generic solutions. The upper bounds were derived in characteristic zero, so they do not rely on preservation of degree under reduction.

For each additional index outside the selected triple, let $f=N/D$ be its cross ratio after Cramer's substitution. In the quotient by the squarefree degree-$n$ polynomial the code verifies that $D$ is a unit and the $n$ vectors $N^jD^{n-1-j}$ for $0\le j<n$ are linearly independent. After splitting this is an invertible Vandermonde matrix up to diagonal scaling. The $n$ values of $f$ are distinct. Distinct residues remain distinct after lifting. Since the upper bound is attained, these are all generic solutions. This proves recovery for all sixty choices of a triple and an additional coordinate.

## 4. Bounding the number of matches

Let $d_I$ be the triple degrees in the table. For two independent lower shapes take the projective closures of the graphs of the two maps to $(\mathbb P^1)^6$, using any projective compactifications of the three-dimensional parameter spaces. Each graph is irreducible of dimension three. On their product let $x_i,y_i$ be the corresponding target coordinates. The six matching equations $x_i=y_i$ are of bidegree $(1,1)$ in the respective pairs of projective coordinates.

Deform each matching equation to the union $x_i=a_i$ or $y_i=b_i$ by a pencil of bidegree $(1,1)$ equations, with the same pencil parameter and independent generic constants. At the split end, imposing four coordinates on either side is impossible by dimension. Each choice of three on each side has $d_I d_{I^c}$ solutions, all simple, because generic triple fibres avoid the graph boundaries and are étale in characteristic zero. These sets are disjoint, since overlap would prescribe at least four coordinates on some side.

The product of graph closures is projective, so all solutions at a general pencil parameter specialize into this finite split fibre. Each split point is simple, giving exactly one local branch there. At the matching end the generic solutions on the main component are also simple. Indeed the two unrestricted maps to top shapes are smooth at their generic points in characteristic zero, and the generically finite matching projection is generically étale. Each of those solutions persists on deformation. Other components at the matching end need not be counted. Hence

$$
 \deg\rho\le \sum_{|I|=3}d_I d_{I^c}=1376.
$$
