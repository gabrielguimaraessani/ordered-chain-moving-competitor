# Matching two independently specified lower shapes

Work in characteristic zero. This note uses two inputs from the accompanying nine-observation study. The regular two-layer model is generically recoverable from eight entries. The generic three-layer fibre at nine observations is geometrically integral of dimension one. These inputs are needed to identify the component. No assertion on the exact genus or its automorphism group is needed.

Let $S$ be the space of eight-entry rows produced by two layers modulo simultaneous projective changes of their entries. Let $T_0$ be the analogous space of three-layer chains with nine observations, retaining the chain, and $B_0$ the space of shapes of nine observations. Let $Z_0$ denote the main component of ordered pairs of distinct normalized chains with the same observations up to projectivity. All statements are birational and concern the regular open unless explicitly specified.

**Proposition.** The rational map

$$
 \rho: Z_0\dashrightarrow S\times S
$$

recording the two first-increment rows up to projectivity is dominant and generically finite. Its geometric degree $d$ satisfies

$$
 5\le d\le 5120.
$$

Consequently there is no rational choice of a matching pair on the main component over two independent generic lower shapes, even over an algebraically closed constant field of characteristic zero. Over the rationals, images of rational matching pairs under this projection form a thin subset of $S^2$. This says nothing directly about thinness under the different projection $Z_0\to T_0$ that forgets one explanation. In particular it does not exclude unirationality of $Z_0$.

## 1. Coordinates for a layer

For $q(t)=a+2bt+ct^2$ put

$$
 U_j=\frac{a+b(x_j+x_{j+1})+cx_jx_{j+1}}{x_{j+1}-x_j},
 \qquad s=b^2-ac.
$$

When $a=1$, the ordered increments are $1/(U_j-b)$. Simultaneous projective coordinate change on the input transports $q$ by the binary quadratic change of variables divided by the determinant of the change. This follows by expressing the numerator as a symmetric bilinear form and the denominator as a determinant. Thus $U$ and $s$ are invariant under transport and have weights one and two under rescaling of $q$. The next axis is transported with the change in increment coordinates. These are assertions on dense open charts.

The data $(U,s)$, up to this scaling, recover the normalized row and its axis. Send $x_0$ to zero, rescale to $a=1$, and kill $b$ by a projectivity fixing zero with derivative one there. Indeed substituting $t/(1+ht)$ in the binary form changes $b$ to $b+ah$. The remaining representative has $q=1-st^2$, and

$$
 x_{j+1}=\frac{1+U_jx_j}{U_j+sx_j}.
$$

The freedom left is a dilation of $x$ inducing exactly the weighted scaling above.

Use the following coordinates for the shape of an ordered row of $n$ points,

$$
 c_i(x)=\frac{(x_i-x_{i-1})(x_{i+2}-x_{i+1})}
 {(x_{i+1}-x_{i-1})(x_{i+2}-x_i)},\qquad 1\le i\le n-3.
$$

Fixing the first three entries determines each successive entry by a linear fractional equation. Direct substitution gives

$$
 c_i(x)=\frac{U_i^2-s}{(U_{i-1}+U_i)(U_i+U_{i+1})}.
$$

Indeed $(U_i^2-s)(x_{i+1}-x_i)^2=q(x_i)q(x_{i+1})$, and $U_{i-1}+U_i=q(x_i)(x_{i+1}-x_{i-1})/[(x_i-x_{i-1})(x_{i+1}-x_i)]$.

## 2. Coordinates for matching

A lower row $u$ is constructed from $P=(a,b,c,z_0,h,k,u_0)$ by

$$
 z_{j+1}=\frac{a+bz_j}{1+cz_j},\qquad
 u_{j+1}=\frac{h+(k+z_j)u_j}{z_j-k-u_j},\qquad 0\le j\le6,
$$

where $z_7$ is unused. This is exactly a lower two-layer chart. The polarized output of $h+2kt+t^2$ on $u$ is $z$, and the constant terminal increment means that $z$ is a projective orbit. Conversely a generic projectivity $t\mapsto (a+bt)/(1+ct)$ is the inverse ordered update at constant increment $a$ with coefficients $(b-1)/a$ and $-c/a$. The coordinate change between polarized and ordered rows conjugates projectivities.

By eight-entry recovery the unnormalized row space has dimension seven. Normalization subtracts three, so $S$ has dimension four. It is rational. On setting $u_0,u_1,u_2$ to $0,1,2$, choose $h,k$ freely. The first two polarized outputs are then known, and carrying $z_0$ to $z_1$ is one linear constraint on the projectivity. The remaining two projectivity parameters generate the remaining entries. Generic recovery gives the inverse.

Choose any rational representative $u$ of the lower shape, and put

$$
 U_j=\alpha+\frac{1}{u_j-\iota},\qquad \theta=(\iota,\alpha,s).
$$

Every generic projectivity of $u$ has this form modulo output scaling. Consequently $T_0$ is birational to $S\times\mathbb A^3$. Write $C(P,\theta)$ for the six values of $c_i$ from Section 1. Matching solves the six equations

$$
 C(P,\theta)=C(Q,\phi).
$$

After choosing normalized representatives, the parameter count is $4+4+3+3-6=8$. The main component has this dimension because its generic fibre over $B_0$ is an open in a product of two geometrically integral curves. In particular it is geometrically integral. A dimension count alone would not prove dominance of $\rho$.

## 3. Five branches at one pair of lower shapes

Use the prime 43 and take

$$
 P=(37,17,34,0,4,23,41),\qquad Q=(30,38,2,42,4,23,31).
$$

Their rows are reverses, and their shapes are $(39,29,23,9,21)$ and $(21,9,23,29,39)$. The last column gives the determinant of the six matching equations with respect to the two triples, in the order $\theta,\phi$.

| $\theta$ | $\phi$ | Common shape | Determinant mod 43 |
|---|---|---|---:|
| 42,15,13 | 14,2,1 | 8,30,34,26,22,19 | 9 |
| 17,1,12 | 17,1,12 | 33,25,5,5,25,33 | 18 |
| 40,30,42 | 17,16,15 | 2,31,12,18,29,41 | 19 |
| 17,16,15 | 40,30,42 | 41,29,18,12,31,2 | 19 |
| 14,2,1 | 42,15,13 | 19,22,26,34,30,8 | 9 |

Run `python verify_shapes.py` for an exact check. The computation uses $f(z+43e_j)-f(z)$ modulo $43^2$, divided by 43, to recover derivatives modulo 43. Every denominator used in the check is a unit. At both inputs the row and lower-shape differential ranks are seven and four. At each match the unrestricted differentials of $C$ on the two sides each have rank six. The common shapes reconstruct nine distinct entries.

To justify the implication for generic degree, first lift all five matches over the same integer parameters $P,Q$ by multivariate Hensel lifting. Each invertible determinant remains invertible. Next allow all fourteen lower parameters to vary independently over a formal power series ring over $\mathbb Q_{43}$. Formal implicit solution gives five distinct solutions with the same varying lower parameters. Their common top shapes remain pairwise different. The lower shapes now represent the generic point of $S^2$. The reversals were used only for the initial specialization.

Each branch meets the main component generically. In fact any tangent variation on one unrestricted side can be matched on the other, since the other unrestricted differential has rank six. Thus projection to either ten-parameter side is submersive. The lifted families therefore have generic chains on both sides and generic top shape. This avoids inferring generic regularity from regularity of one special row. By geometric integrality over the generic top shape there is only one such component, and the unequal lower shapes exclude the diagonal. Consequently $\rho$ is dominant and generically finite between spaces of dimension eight. After common scalar extension to the fraction field of the formal power series ring its generic fibre contains at least five distinct points.

## 4. A degree bound by monomial counting

Over the geometric generic point, normalize each nonzero $s$ to one by choosing a square root. There are two choices per side. Write $U_j=M(u_j)/E(u_j)$ for linear forms $M,E$ up to joint scaling, giving a point of $\mathbb P^3$. Let $M_j=M(u_j)$ and $E_j=E(u_j)$. Then

$$
 c_i=\frac{(M_i^2-E_i^2)E_{i-1}E_{i+1}}
 {(M_{i-1}E_i+M_iE_{i-1})(M_iE_{i+1}+M_{i+1}E_i)}.
$$

Both numerator and denominator are linear combinations of quartic monomials in the four coefficients with total $E$-degree at least two. Let $Y$ be the image closure of the map defined by all those monomials. On $E_0^{*}\ne0$, where $E_0^{*}$ denotes the constant coefficient of $E$, the ratios of monomials to $(E_0^{*})^4$ recover all affine coordinates. Likewise the other coefficient of $E$ can be used. The map is an isomorphism onto an open on these charts.

The degree-$t$ piece of the homogeneous coordinate ring has dimension

$$
 \sum_{j=2t}^{4t}(j+1)(4t-j+1)=\frac{16}{3}t^3+O(t^2).
$$

Indeed every such monomial factors into $t$ quartics with at least two $E$ factors each, by first distributing two $E$ factors to each quartic and then filling the remaining slots. Thus $\deg Y=32$. The Segre image of $Y\times Y$ has degree $\binom{6}{3}32^2$ by multiplying the two Hilbert functions. Each cleared matching equation is a hyperplane on this Segre image.

A proper generic matching point is isolated there, since in the open parameter charts the matching describes the actual fibre product and $\rho$ is generically finite on its main component. Additional components away from the generic point of that component cannot change this. Successive hyperplane sections bound the number of isolated points by the degree even if there are positive-dimensional components at the boundary. At each step a component contained in the hyperplane is retained, and any other component is cut into components of total degree at most its degree. Finally, four distinct sign choices represent each generic point of the original matching problem. It follows that $4d\le\binom{6}{3}32^2$.

A rational section of a dominant generically finite map between integral varieties of equal dimension would force degree one. The thinness assertion is the definition of a thin image of degree greater than one, together with the lower-dimensional images of any excluded proper strata. The bounds do not identify the exact degree.
