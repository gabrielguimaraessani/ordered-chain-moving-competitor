# A common conic for two explanations

The following birational test uses no chosen cross-ratio chart on the observed row. It works for two axes on any sufficiently long generic common row. Apply it to eight polarized increments per explanation for the nine-observation problem. All formulas are rational in characteristic zero.

## Four conditions instead of six

Take two rows $U,V$ of length eight and put $P_j=(U_j,V_j)$. For $1\le i\le7$ take the line through $-P_{i-1}$ and $P_i$, with equation $\alpha_i u+\beta_i v=\gamma_i$. Explicit coefficients are

$$
 \alpha_i=V_{i-1}+V_i,\quad
 \beta_i=-(U_{i-1}+U_i),\quad
 \gamma_i=U_iV_{i-1}-V_iU_{i-1}.
$$

Assume that the seven directions are distinct. On a dense open, $U,V$ are polarized increments of two axes on a common ordered row if and only if there is a binary quadratic form $D$ such that

$$
 \gamma_i^2=D(\alpha_i,\beta_i)\qquad(1\le i\le7).
$$

In particular the first three equations determine $D$ by interpolation. The other four are explicit tests. Equivalently the seven-by-four matrix with rows $(\alpha_i^2,2\alpha_i\beta_i,\beta_i^2,\gamma_i^2)$ has rank three. The qualification concerning the open includes the nonzero denominators in the reconstruction below and nonsingularity of $D$. Boundary configurations need separate treatment.

To obtain the normalized matching problem, impose that each of $U,V$ belongs to the seven-dimensional lower model from Section 2 of `SHAPES.md` and quotient by independent row scalings. The test does not involve any selected normalization of the nine observations. The main component is recovered by retaining the closure of the locus over general observations.

## Necessity

Let the axes be $q,r$, using the polarized ratio $\mathcal P_q(x,y)=q[x,y]/(y-x)$ with $q[x,y]=a+b(x+y)+cxy$ for $q(t)=a+2bt+ct^2$. At $x_i$ the sum of the incoming and outgoing polarized ratios of any axis $f$ is

$$
 f(x_i)\frac{x_{i+1}-x_{i-1}}{(x_i-x_{i-1})(x_{i+1}-x_i)}.
$$

The line condition therefore says that $f=\alpha_i q+\beta_i r$ vanishes at $x_i$. The outgoing ratio for this combination is $f'(x_i)/2=\gamma_i$, while the incoming one is its negative. Squaring gives precisely the stated equation with $D(\alpha,\beta)=\operatorname{disc}(\alpha q+\beta r)$, where $\operatorname{disc}(a+2bt+ct^2)=b^2-ac$.

## Sufficiency with explicit rational inversion

Make an invertible linear change of the pair of output coordinates whose first row is $(\alpha_1,\beta_1)$ and whose second row is any independent row. Use the transformed $P_j$ and line coordinates for the next formulas. The first line is now $u=g$, with $g=\gamma_1\ne0$. Changing coordinates here is temporary, so it imposes no invariance of the lower model under mixing. The transformed discriminant form is

$$
 D(\alpha,\beta)=g^2\alpha^2+2h\alpha\beta+k\beta^2.
$$

Put $b=h/g$, $c=b^2-k\ne0$. Set

$$
 q(t)=2gt,\qquad r(t)=1+2bt+ct^2.
$$

These axes have the required discriminant pencil. Set $x_1=0$ and for $2\le i\le7$ take

$$
 x_i=\frac{\gamma_i-g\alpha_i-b\beta_i}{c\beta_i}.
$$

The derivative condition is immediate. The discriminant identity implies the root condition since $f'(t)^2/4-\operatorname{disc}(f)$ equals the quadratic coefficient of $f$ times $f(t)$. For each interior edge $1\le j\le6$ the pair of polarized ratios therefore lies on line $j$ and on the negative of line $j+1$. This intersection is uniquely $P_j$. The endpoints are

$$
 x_0=-\frac{1}{V_0+b},\qquad
 x_8=x_7\frac{U_7+g}{U_7-g}.
$$

The first expression matches $V_0$, and $U_0=-g$ already holds. The second matches $U_7$ and hence also $V_7$ because $\beta_7\ne0$. Finally undo the output transformation on the pair of axes. This proves sufficiency without extracting a square root.

For uniqueness up to projective change, use coordinates carrying $x_1$ and the second root of the first transformed axis to $0,\infty$. Its polarized output at $x_1$ fixes that axis as $2gt$. A dilation makes the constant coefficient of the second axis one. The discriminant pencil now forces both remaining coefficients as above. Thus every regular generic realization yields the same normalized solution.

## Relation with the matching coordinates

For fixed lower shapes write $U,V$ as independent projective images of their representatives, each modulo scaling. This leaves four parameters. The interpolated conic imposes four equations. Its values on $(1,0)$ and $(0,1)$ in the original output coordinates recover the two discriminants $s$ from `SHAPES.md`. Conversely the six cross-ratio equations in that note express equality of the reconstructed observations. The formulations agree on their common open. The conic test eliminates both discriminants simultaneously and retains a rational inverse.
