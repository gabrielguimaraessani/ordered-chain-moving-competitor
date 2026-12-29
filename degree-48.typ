#set document(title: "The First Moving Competitor for Ordered Difference Chains", author: "Gabriel Magalhães Nunes Guimarães", description: "Preprint, Version 1.0.0, 2026-12-29. Gabriel Magalhães Nunes Guimarães, ORCID 0000-0001-6289-2233. License CC-BY-4.0. A preliminary auxiliary copy of degree-48.pdf was previously circulated inside background/ of #18 (DOI 10.5281/zenodo.25728779).", keywords: ("ordered rational differences", "algebraic curves", "algebraic correspondences", "identifiability", "computational algebraic geometry", "Version 1.0.0"), date: datetime(year: 2026, month: 12, day: 29))
#let navy = rgb("#152f46")
#let teal = rgb("#006d66")
#let grey = rgb("#446274")
#let pale = rgb("#eef7f6")
#let light = rgb("#cbdcdd")
#let sans = "DejaVu Sans"
#let sf(body, sz: 9pt, col: teal) = text(body, font:sans, size:sz, fill:col)
#let top(title, subtitle) = {
  heading(level:1,title)
  block(above:5pt,below:13pt,width:100%,sf(subtitle,sz:10.3pt,col:grey))
}
#let claim(tag,body) = block(width:100%,inset:10pt,above:9pt,below:10pt,fill:pale,stroke:(left:2pt+teal))[
  #sf(upper(tag),sz:8.5pt) #v(1pt)
  #body
]
#let sub(body) = heading(level:2,body)
#let caption(body) = block(width:100%,above:4pt,below:8pt)[#sf(body,sz:8.6pt,col:grey)]
#set page(paper:"a4",margin:(top:21mm,bottom:21mm,left:21mm,right:21mm),
  header:context [#sf([ORDERED DIFFERENCES   /   COMPETING EXPLANATIONS],sz:8pt) #h(1fr) #sf([PREPRINT],sz:8pt,col:grey)
  #v(-3pt)
  #line(length:100%,stroke:.5pt+light)],
  footer:context [#line(length:100%,stroke:.5pt+light)
   #v(-3pt)
   #sf([2026-12-29   /   VERSION 1.0.0],sz:8pt,col:grey)#h(1fr)#sf([#counter(page).display("1")  /  #counter(page).final().at(0)],sz:8pt)])
#set text(font:"Libertinus Serif",size:12.8pt,fill:navy,lang:"en")
#set par(justify:true,leading:.78em,spacing:.78em)
#show heading.where(level:1): it => block(above:0pt,below:6pt)[#text(it.body,size:21.3pt,weight:"semibold")]
#show heading.where(level:2): it => block(above:12pt,below:6pt)[#text(it.body,size:13.6pt,weight:"semibold",fill:teal)]
#show math.equation.where(block:true): set block(above:7.6pt,below:7.6pt)
#show link: set text(fill:teal)
#let br=pagebreak
#let matab(..cells) = table(columns:(.9fr,1.3fr,1.35fr,1.3fr),align:(center,center,center,center),stroke:none,fill:(x,y)=>if y==0 {navy} else if calc.odd(y) {pale}, inset:6pt, ..cells)
#let th(body)=sf(body,sz:8.5pt,col:white)
#let tab(cols,..cells)=table(columns:cols,align:(x,y)=>if x==0{left}else{center},stroke:none,fill:(x,y)=>if y==0 {navy} else if calc.odd(y) {pale},inset:5pt,..cells)
#text(size:23pt,weight:"semibold")[The First Moving Competitor for#linebreak()Ordered Difference Chains]
#v(5pt)
#sf([Nine observations, a simple Jacobian and two sharp degree thresholds],sz:10.4pt)
#v(8pt)
#text(size:12.5pt,weight:"semibold")[Gabriel Magalhães Nunes Guimarães] \
#sf([ORCID #link("https://orcid.org/0000-0001-6289-2233")[0000-0001-6289-2233]   /   Version 1.0.0   /   2026-12-29   /   #link("https://creativecommons.org/licenses/by/4.0/")[CC BY 4.0]],sz:9.5pt,col:grey)
#v(5pt)
Consider three ordered operations on adjacent entries, each with its own pair of coefficients, terminating at a nonzero constant. The operation is
$ T_(A,B)(x,y)=(y-x)/(1+A x+B x y). $
A regular explanation records the full chain on the open where all forward and inverse operations are defined and nondegenerate. Write $K=QQ(x_0,...,x_8)$ for the field of independent observations. The smooth complete curve $X$ of explanations has a regular open $U$. Giving one generic explanation $P$ enlarges the field to $E=K(X)$.

#claim("Main theorem  /  a sharp degree threshold")[
The geometric endomorphism ring of the Jacobian of $X$ is $ZZ$. A distinct algebraic explanation that varies with $P$ has degree at least *48* over $E$. Every moving competitor of degree 48 comes from deleting $P$ from a fibre of a degree-49 pencil. The bound is attained. Over $E$ there are only finitely many closed points of degree at most 48, including those independent of $P$.
]
A closed point of degree $d$ packages $d$ conjugate geometric solutions. Its degree measures a field extension. Here the new explanation is compared with an already supplied generic explanation, with the observations held fixed. It does not count the rational solutions for a numerical input. A point is *moving* if its geometric output varies as $P$ varies with the observations fixed. A point algebraic over $K$ is called constant in this sense. The lower bound 48 does not exclude constant algebraic points of smaller degree.

#sub[Which question remains open?]
All algebraic competitor loci of generic degree at most 48 over the supplied tuple, taken together, contribute only a thin set of rational tuples. In degree 49 there is already a one-parameter collection of covers that accounts for all remaining collisions on a dense open. Each fixed nonzero shift has full geometric symmetric group. The union over rational shifts is the unresolved arithmetic problem.

#caption[A preliminary auxiliary copy of #raw("degree-48.pdf") was previously circulated inside #raw("background/") of \#18, DOI #link("https://doi.org/10.5281/zenodo.25728779")[10.5281/zenodo.25728779]. See the next page for the relation to earlier work. Computer-assisted preprint; independent mathematical review is pending.]
#br()

#top([Prior circulation and relation to earlier work],[Shared geometric inputs and the additional correspondence-theoretic questions.])
This paper follows the ordered rational difference model of \#11 [10] and the earlier work on rational and complex identifiability and inversion in \#12 [11]. The field $K$ is generated by the independent observations; the marked field $E=K(X)$ additionally contains the supplied generic explanation $P$.

#sub[Previous circulation]
An earlier version of this manuscript appeared as auxiliary material in the research bundle accompanying [\#18, DOI #link("https://doi.org/10.5281/zenodo.25728779")[10.5281/zenodo.25728779]] [14]; the present paper isolates the correspondence-theoretic results and provides their proofs and reproducibility material. Specifically, a preliminary auxiliary copy of #raw("degree-48.pdf") was previously circulated inside #raw("background/") of that record. The concept DOI for all versions of \#18 is #link("https://doi.org/10.5281/zenodo.25728778")[10.5281/zenodo.25728778]. The two main notes of \#18 address rational identification at every depth and minimum-height selection at depth three. The present standalone release retains the mathematical arguments of the preliminary copy.

#sub[Relation to gonality and rigidity]
The overlap with \#13 [12] consists of the geometric inputs listed in Section 1: the same nine-observation curve, its plane degree 56, genus 321, gonality 49, trivial automorphisms, restrictions on nets, and rational points over $K$ and $E$. Those inputs are taken from \#13 and are not claimed as new. The present classification concerns correspondences on $X times X$ and low-degree closed points, extending beyond the description of rational points in \#13.

#sub[Relation to the generic Mordell–Weil group]
Both this paper and \#16 [13] present the infinitesimal period calculation and the test that shows $"End"_(overline(K))(J)=ZZ$. In \#16 this endomorphism result determines how the Mordell–Weil rank changes when generic points are added; \#16 also computes the Mordell–Weil ranks over $K$ and over constant extensions. Here the same endomorphism property, reproduced with its certificates in Sections 2–5, is used to obtain the minimal moving degree 48, classify the minimal correspondences, and establish finiteness through degree 48. The arguments do not compute or use the rank values established in \#16.
#br()
#top([1. Geometry used in the argument],[The plane records the first axis. Its normalization retains the branches.])
Write $q(t)=a+2b t+c t^2$ and put
$ U_i=(a+b(x_i+x_(i+1))+c x_i x_(i+1))/(x_(i+1)-x_i), quad s=b^2-a c. $
In the chart $a=1$, the first ordered output is $1/(U_i-b)$ with $A=2b$ and $B=c$. Transporting subsequent axes allows the use of the polarized row $U_i$. The condition that this row comes from the two remaining layers is the plane equation $F=0$ in $[a:b:c]$. We use $u=a/c$, $v=b/c$.

#sub[Inputs from the preceding study]
#tab((1.27fr,2.33fr),th[Input],th[Proof in the bundled earlier archive],
 [Plane degree 56, genus 321],[#raw("depth/audit/AUDIT.md") and #raw("focus/genus-321.typ")],
 [Branch and adjoint data],[#raw("focus/othertriples/TRIPLES.md") and #raw("focus/sections/ADJOINTS.md")],
 [Gonality 49],[#raw("depth/gon/GONALITY.md")],
 [No free net below 56, trivial automorphisms],[#raw("depth/aut/RIGIDITY.md")],
 [No regular constant section over $K$],[#raw("depth/section/NO_SECTION.md")],
 [Generic chain field and rational points],[#raw("depth/section/IDENTIFICATION.md")])
The published version of the preceding study is \#13 [12]; the bundled archive is a historical snapshot of its supporting proofs. The previous proof realizes $U$ as an open of $X$ and identifies $E$ with the function field of the rational ten-dimensional parameter space $T$. It gives $U(E)=\{P\}$ and $U(K)=emptyset$. On the complete curve there are also 22 boundary points over $K$. Counting these uses rational constants.

#sub[Two specific maps]
The ordinary sevenfold centres labelled 234 and 345 give maps $f:X arrow.r PP^1$ over $K$ of degree 49. A label $i j k$ means the coincidence $U_i=U_j=U_k$. Each map has 738 different simple branch values and geometric group $S_49$ by the earlier branch computation. Either one may be fixed for the rest of this note. We will also use the projection $u$ of degree 56 to compute the infinitesimal variation. Its branch set is different.
#br()
#top([2. A test for scalar endomorphisms],[All geometric endomorphisms are tested by the same three tangent directions.])
Let $J="Jac"(X)$. For an infinitesimal variation of the observations, the weight-one Kodaira–Spencer map sends regular differentials to $H^1(X,cal(O)_X)$. Serre duality represents it by a symmetric matrix $M_i$ for the direction $partial/partial x_i$. We give the residue computation on the next page.

#claim("Proposition 1")[
If $M_0$ is invertible and the joint commutant of
$ R=M_0^(-1) M_1, quad S=M_0^(-1) M_2 $
consists of scalars, then $"End"_(overline(K))(J)=ZZ$.
]
Indeed a geometric endomorphism descends to a finite extension. After shrinking the smooth base it spreads over a finite étale cover. This preserves the tangent directions. Pullback on first cohomology preserves the Hodge filtration and commutes with the Gauss–Manin connection. The curve and its Jacobian have the same first variation, by the Abel map. Thus the induced maps $A,B$ on the two graded pieces satisfy
$ B M_i=M_i A. $
This is functoriality of the map from the first filtration step to its quotient induced by the connection [1]. We obtain $B=M_0 A M_0^(-1)$, so $A$ commutes with $R,S$. Both graded actions are the same scalar. Embed the field of definition into $CC$. The Hodge decomposition is preserved, so the whole Betti action has that scalar. It preserves the integral lattice. Hence it is an integer, and the action on first cohomology is faithful for a complex abelian variety.

#sub[A short commutant certificate]
For a column $e$, let $C(w)=[w,R w,...,R^320 w]$. If $C(e)$ is invertible then every matrix commuting with $R$ equals $h(R)$ for a polynomial of degree at most 320. Indeed its value on $e$ fixes the polynomial and its values on the entire cyclic basis. Commutation with $S$, applied just to $e$, puts its coefficient vector in
$ ker (S C(e)-C(S e)). $
Rank 320 leaves exactly the constant polynomials. This replaces a system on $321^2$ unknowns by two tests on matrices of order 321.
#br()
#top([3. Branch motion and residues],[The calculation is over characteristic zero before taking the modular witness.])
The map $u$ has total ramification $2 dot 321-2+2 dot 56=752$. There are 750 ordinary simple branch points in the smooth affine plane locus. The remaining two occur over the cusps at 147 and 036, each accompanied in the plane by a transverse smooth branch. Each cusp contributes at least one, so these contributions exhaust the budget and all ramification is simple. The lifting argument is given in Section 4.

#sub[Removing the cuspidal terms]
For each direction $i$ let $b_1,b_2$ denote the two cuspidal branch values and compute their velocities by differentiating the two linear coincidence equations at each centre. Take the affine function $ell_i$ interpolating these velocities. Change the target coordinate infinitesimally by $u mapsto u-epsilon ell_i(u)$. This does not change the source curve and freezes both cuspidal branch values. At each other branch point $p$ the adjusted velocity is $w_i(p)=dot(u)_i(p)-ell_i(u(p))$.

#sub[Computing the bilinear form]
Let $G,H$ be adjoints of degree 53. Write $omega_G=G dif u/F_v$. Outside ramification use a lift fixing the target coordinate. Around a simple ramification point use $u=b+t^2$ and a lift fixing the local coordinate $t$. The difference on the overlap is, up to common sign, $dot(b)/(2t) partial_t$. Its contraction with the product of two differentials gives the Serre dual pairing by residues. This is the local form of the Rauch variation formula [2]. At a smooth critical point, $v$ is a local coordinate and $omega_G=-G dif v/F_u$. Thus
$ "Res"_p (omega_G omega_H)/(dif u) = - (G(p)H(p))/(F_u(p) F_(v v)(p)). $
Consequently, ignoring one common sign, the matrix entries are
$ M_i(G,H)= sum_(p) (w_i(p) G(p) H(p))/(F_u(p) F_(v v)(p)), $
where the sum runs over the 750 points. Only the derivatives of the family at the given fibre enter the calculation. No choice of derivatives of the adjoint basis is needed.

#br()
#top([4. Certificate in the branch algebra],[Arithmetic is exact. A modular witness certifies nonzero minors in characteristic zero.])
Use the prime $100003$ and the row
$ (66347,46495,50915,68802,87177,56834,93690,47655,71545). $
The program reconstructs the reduction of the primitive plane equation by the earlier maximal-minor method. The adjoint conditions have rank 1164 in degrees 47 and 53. In the latter degree this leaves $1485-1164=321$ forms. The 1058 nodes from the double discriminant factor and the other local jets lift by the arguments in the references in Section 1. A full minor is a unit, so the reduction kernel basis lifts over the local base, also with all nine observations varying independently.

#sub[Why the velocities lift]
The multiplicity-one part $D$ of the reduced discriminant is squarefree of degree 750. In the algebra $A=bb(F)_100003[u] slash (D)$, the monic gcd of $F,F_v$ in $v$ is linear. Write $v=Y(u)$ for its root. The product $F_u F_(v v)$ is a unit there. After splitting the residue algebra, the system $F=F_v=0$ therefore lifts by the implicit function theorem over an unramified completion with formal observation variables. Its 750 distinct solutions persist. The two cusps persist by the earlier characteristic-zero local proofs. Their reduced $u$ coordinates are 77680 and 63421, distinct and outside $D$.

Let $N$ be the first selected matrix of order 15 whose determinant contains the plane equation. In $A$ the program finds unit pivots of rank 14 and left and right kernel vectors $l,r$. It verifies $l N_v r=0$ and $l N_u r$ a unit. Differentiating the determinant along the lifted branch gives
$ dot(u)_i=-(l N_(x_i) r)/(l N_u r). $
Indeed the adjugate is proportional to $r l$ on each factor and the other determinant factors are units there. Divisibility by the plane equation holds identically in the family by the earlier elimination proof. All denominators used here are units. Only nonvanishing of minors is transferred from this computation.

#caption[The projection at the two cusps is treated by the moving-centre equations. Evaluating the smooth-point residue formula at a singular plane point would be invalid.]
#br()
#top([5. What the ranks establish],[A certificate of absolute simplicity for the generic Jacobian.])
The code evaluates the 321 basis forms in $A$ and uses a trace pairing. For weight $W$ the entry indexed by $j,k$ on the power basis is
$ "Tr"_A(u^(j+k)W)=[u^749] (u^(j+k)W D' mod D). $
This is Lagrange interpolation at the distinct roots of monic $D$. Taking $W=w_i/(F_u F_(v v))$ and changing basis by the evaluation matrix gives the matrices of Section 3.

#tab((2.42fr,.85fr),th[Exact test at the selected row],th[Result],
 [Rank of the adjoint evaluation matrix on the 750 points],[321],
 [Ranks of the nine individual symmetric matrices],[321 each],
 [Projective identities $sum_i x_i^j M_i=0$ for $j=0,1,2$],[All three],
 [Dimension of the span of the nine matrices],[6],
 [Rank of $C(e)$ for the first coordinate vector],[321],
 [Rank of $S C(e)-C(S e)$],[320])
#caption[The projective identities come from infinitesimal translation, dilation and the remaining projective direction. They are consistency checks. The last two ranks and invertibility of the first matrix give the endomorphism test.]

The full cyclic rank and the lower bound 320 on the last rank persist generically. Its first column vanishes identically. The variation has rank at most six because simultaneous projective changes preserve the isomorphism class. We have proved
$ "End"_(overline(K))(J)=ZZ, quad "rank"(d "Per")=6. $
In particular $J$ is absolutely simple. A proper positive-dimensional abelian subvariety would give a nontrivial rational idempotent by complete reducibility. Equivalently one may compose its inclusion, the dual map and a polarization to obtain an endomorphism of intermediate positive rank.

#sub[Maps to curves]
A nonconstant morphism from $X$ to a positive-genus curve $Y$ injects its Jacobian up to finite kernel, since pushforward after pullback multiplies by the degree. Simplicity forces $g(Y)=321$, and Riemann–Hurwitz then forces degree one. In particular there is no elliptic quotient of any degree.
#br()
#top([6. The sharp lower bound],[The argument concerns both projections of a moving correspondence.])
Work over algebraically closed constants containing $K$. Let $C$ be an integral curve in $X times X$ distinct from the diagonal and dominant over both factors. At a general $P$ write the first projection fibre as $D(P)=Q_1+...+Q_d$. Its points are distinct, different from $P$ and locally nonconstant, since both projections from the normalization are finite and separable.

#claim("Theorem 2")[
Both projection degrees are at least 48. If one is 48, the correspondence is the residual part of the fibre square of a degree-49 map to the projective line. Its other degree is also 48.
]
The divisor class map $P mapsto [D(P)]$ induces an endomorphism of $J$, hence multiplication by some integer $n$. Thus
$ [D(P)]=[D(P_0)]+n[P-P_0]. $
Differentiating Abel–Jacobi for each regular differential $omega$ gives
$ sum_j omega(Q_j) dot(Q)_j=n omega(P) dot(P). $
This trace argument is related to [3]. Every coefficient on the left is nonzero for general $P$ in local coordinates. If $n=0$, the divisor $D(P)$ moves in a fixed linear system, so $d>=49$. Otherwise the canonical evaluations at $P,Q_1,...,Q_d$ are dependent. Riemann–Roch gives $h^0(P+D(P))>=2$, hence $d>=48$. Interchanging factors proves the other bound.

#sub[Equality forces a single pencil]
Suppose $d=48$. The divisors $H(P)=P+D(P)$ have degree 49. Each gives a complete pencil without base points by gonality. We show the class is constant. If $m=n+1$ is nonzero, the class varies with derivative $m$ times evaluation at $P$. Choose a local family of sections of these pencils through any section at the general parameter. This is possible by constancy of $h^0$. Its zero divisor varies in the same divisor class as $H(P)$.

For any such zero divisor $H'$ the tangent to the class annihilates $H^0(K_X-H')$, by the differential of the Abel map. In particular this holds for a general reduced $H'$ avoiding $P$. To see the annihilation directly, differentiate the sum of the Abel integrals at the moving support of the reduced divisor. Each evaluation vanishes for a differential that vanishes along the divisor.
#br()
#top([7. Minimal competitors and tangents],[The classification extends six degrees beyond the minimum.])
Since $H'$ avoids $P$, this annihilation says every section of $K_X-H'$ vanishes at $P$. Riemann–Roch gives
$ h^0(H'+P)=h^0(H')+1=3. $
A series of dimension at least two and degree below 56 is impossible. Removing its fixed part and taking a general three-dimensional generating space would give a forbidden free net. Thus $m=0$ and $H(P)$ belongs to one fixed pencil. Its member through $P$ is unique, proving Theorem 2. Conversely, the off-diagonal residual of any degree-49 pencil is generically reduced. Every component dominates both factors and has degree at least 48, so there is exactly one. This proves sharpness.

#sub[Classification for first projection degree $d<=54$]
If $n=0$, $D(P)$ moves in a fixed pencil of degree $d$ without a fixed point, since $C$ is integral with two dominant projections. Thus $C$ is the relation $f(Q)=g(P)$ for a pencil $f$ of degree $d$ and a nonconstant map $g$. Indeed $P$ parametrizes members of the pencil by $g$, and the general fibre is exactly the complete member.

If $n!=0$, $P+D(P)$ has degree at most 55, hence exactly two sections. The trace relation has all coefficients nonzero. Removing any one of the points leaves independent evaluations because the space of relations has dimension one. Thus the pencil is free. When $n=-1$ this is precisely the residual construction, now in degree $d+1$.

If $n$ is neither 0 nor $-1$, the preceding tangent argument requires a net of degree $d+2$. Necessarily $d=54$. The uniqueness proved in Section 10 implies $2P+D(P) tilde L$, where $L$ is the plane line bundle and $tilde$ denotes linear equivalence. Thus $D(P)$ is the residual intersection of the tangent line at $P$ with the plane model and $n=-2$.

#caption[At a general smooth point the tangent has contact two in characteristic zero. The residual cycle has degree 54. A fixed residual point would make every tangent pass through it and give a projection with identically zero differential. Each moving component has degree at least 48, so the cycle is integral and reduced. This realizes the last case.]

#br()
#top([8. Arithmetic finiteness through degree 48],[A single finite collection controls all low-degree algebraic restrictions.])
Let $F$ be a finitely generated extension of $QQ$ containing $K$. A closed point on $X_F$ has degree equal to its residue field degree over $F$.

#claim("Theorem 3")[
The union of the closed points of degrees 1 through 48 on $X_F$ is finite. There are infinitely many of degree 49, including infinitely many in $U_F$. There are only finitely many degree-49 pencils over $F$ up to target coordinates.
]
Use a rational boundary point to translate the Abel image $W_d$ of $"Sym"^d X$ into $J$. For $d<321$ it is proper by dimension. The group $J(F)$ is finitely generated by [4]. By Mordell–Lang [5], the closure of its intersection with $W_d$ is a finite union of abelian translates. Simplicity permits only points. For $d<49$ each effective class has a unique effective representative by gonality. This proves the first assertion by taking sums of conjugates, as in [6].

For $d=49$, the classes are still finite in number and a pencil must be complete by the absence of nets. The map $f$ of Section 1 has infinitely many fibres over $F$. Only finitely many can include points of smaller degree, boundary points or ramification. Every other fibre is a closed point of degree 49.

#sub[From a point over $E$ to a locus over $T$]
Put $Z=(T times_(bb(A)^9) T) without Delta$ on a suitable open. Each integral competitor locus over $QQ$ dominant and generically finite over the first $T$ is exactly the closure of a closed point of the regular off-diagonal generic fibre. Conversely each such point has a unique closure in $Z$. For degrees through 48, Theorem 3 with $F=E$ proves finiteness of the entire collection. Each has degree at least two by the previous rational uniqueness theorem. Their rational images together are thin [7].

#caption[This quantifies over all dominant integral loci of bounded generic degree at once. One cannot append arbitrary vertical components, or measure the degree only after specializing to a numerical tuple.]
#br()
#top([9. Ordered and unordered samples],[Here the samples are generic explanations of the same nine observations.])
Write $E_r=K(X^r)$ with coordinates $P_1,...,P_r$. Over this field call a point new and moving if it is neither algebraic over $K$ nor one of the supplied coordinates. For the unordered field $E_r^("sym")=K("Sym"^r X)$, make the same exclusions geometrically, including the whole orbit of supplied points.

#claim("Theorem 4")[
The minimum degree for a new moving point over $E_r$ is 48 for every $r>=1$. Over $E_r^("sym")$ it is 49 for every $r>=2$.
]
Take the divisor of conjugates of a moving point of degree at most 48. Choose a coordinate on which the divisor depends. Fix all other coordinates generically over an algebraically closed field. A varying component of the divisor yields a correspondence as in Section 6 by closing its graph over that variable. A diagonal component would mean the original irreducible point contains a supplied coordinate, which is excluded. Hence a varying component uses all 48 degrees. It is the residual of a pencil through that coordinate.

The pencil is defined over the field of the other coordinates. Indeed its class is obtained by adding the chosen coordinate to the divisor and is independent of that coordinate by Theorem 2. It descends by geometric integrality, or by evaluating the extended class map at a rational boundary point. There are finitely many rational classes of effective degree 49 over the other-coordinate field by Section 8. More directly, the rational class map from the remaining product to $W_49^1$ must be constant. Restrict to a single variable. A nonconstant map to the Picard variety would have scalar derivative a nonzero multiple of evaluation, forcing a net of degree 50 by Section 7. Thus the pencil descends to $K$, using the rational boundary point to represent its class.

Conversely a single residual stays irreducible after adjoining independent coordinates by geometric integrality. The residual depends on just one coordinate, so it is never symmetric for $r>=2$. On extending an unordered point to $E_r$, any new moving component would have to occupy its whole degree 48, contradicting this asymmetry. Conversely an ordered residual attains 48. For the unordered upper bound take the fibre of $f$ over $sum_i f(P_i)$. This symmetric value is nonconstant and differs from each $f(P_i)$. It has no constant preimages. Every component is new and moving, so it is a single point of degree 49.
#br()
#top([10. The curve remembers the observations],[The precise loss of information is reversal and simultaneous projectivity.])
The geometric moduli map from the six-dimensional space of ordered rows modulo projectivity to the moduli of genus-321 curves has degree two onto its image. Here are the proof steps. Full details and the finite certificate are in #raw("recovery/").

#sub[Uniqueness of the plane model of degree 56]
For the plane adjoint ideal $cal(I)$ of length 1164 the degree-47 rank gives $H^1(cal(I)(47))=0$. Any line meets the adjoint scheme in length at most 40 by the multiplicity count and the frame of two sevenfold and two sixfold centres. Every sheaf of length two is killed by some linear form. Successive restriction to such lines gives surjectivity on every finite quotient of $cal(I)(48+m)$ of length at most $2m+2$ for $0<=m<=5$. Applying adjunction and Riemann–Roch gives
$ h^0(k L+D)=h^0(k L) quad (0<=k<=5, quad 0<=deg D<=12-2k) $
for all effective $D$. By the earlier syzygy dichotomy, any other free degree-56 net would have line bundle $L-D+D'$ with both divisors of degree seven. Cancel common terms. Since $h^0(L+D')=3$, imposing any remaining nonempty $D$ leaves at most two sections. Hence the plane net is unique.

#sub[Reading the labels]
An isomorphism of curves now carries over to the plane. At the fourteen distinguished singularities the two equalities $U_i=U_j=U_k$ each give two linear conditions on the eight covectors. After eliminating common translation there are 21 unknowns. Of 768 possible labellings preserving the types, 766 yield rank 21. Only identity and reversal yield rank 20. In original coordinates the quadratic form $Q(u,v,w)=v^2-4u w$ satisfies
$ Q(U_i)=1, quad Q(U_(i+1)-U_i)=4. $
The differences determine the transported form by a rank-six system. The first equations then determine the translation. Polar lines on the conic cut out the adjacent observation pairs. Reversal does preserve the model by inversion of the terminal projectivity, and is generically distinct.

#caption[Maximal variation implies general type of some sufficiently high fibre power [8]. This does not specify the second power, which is the one required for the pair problem.]
#br()
#top([11. One variable for rational collisions],[A full symmetric group for every nonconstant target function except one.])
Take the fixed map $f$ of Section 1. Here the constant field is $k=overline(K)$. For any nonconstant $a in k(X)$, consider the 49 solutions of $f(Q)=a(P)$ over $k(X)$.

#claim("Theorem 5")[
If $a!=f$, the splitting group is $S_49$. At $a=f$ the supplied solution splits off and the remaining 48 have group $S_48$.
]
Let $Y$ be the Galois closure over the target line, with group $G=S_49$. Failure of the full group after base change along $a$ gives a lift of $a$ to some $Y slash H$ for a proper subgroup $H$. Indeed the specialized generic Galois action fixes a coset for its own image subgroup. Complete the resulting rational map of curves.

Let $m=[G:H]$. If $H=A_49$ the quotient is the double cover branched at the 738 values, of genus 368. Otherwise $m>=49$ since an action on fewer letters must kill the simple alternating group by order comparison. The transpositions in $H$ form the edges of disjoint complete graphs, as conjugation closes each connected component. A connected graph would give $H=G$. Thus at most $binom(48,2)$ transpositions belong to $H$, with equality only for a point stabilizer. A branch transposition fixes at most a fraction $47/49$ of the cosets, by counting conjugates. Every branch therefore contributes at least $m/49$ to ramification. Consequently
$ 2g(Y slash H)-2 >= m(-2+738/49) >= 640. $
Equality is possible only for a point stabilizer, whose quotient is $X$. A nonconstant map from $X$ forces equality and is then an automorphism. As the automorphism group is trivial, $a=f$. Pulling back along $f$ leaves exactly the point stabilizer, giving the last assertion.

#sub[A consequence over finitely generated fields]
For any finitely generated field $F$ containing $K$, all but finitely many values in $PP^1(F)$ give group $S_49$. Indeed a drop away from branch points produces an $F$-point on one of finitely many proper quotients just considered. Each has genus at least 321 and hence finitely many such points by [4, 5] applied to its Abel embedding after a finite extension.
#caption[The argument also works for any nonconstant rational function on a product of copies of $X$. Restrict to a generic variable on which it depends. The only exceptions are the functions $f(P_i)$.]

#br()
#top([12. Independent shifts and the remaining gap],[Every finite list can be treated simultaneously.])
Choose the target coordinate of $f$ over $K$ so that infinity is unbranched. Write $B$ for the set of 738 finite branch values. For distinct nonzero constants $s_1,...,s_r$ in $k=overline(K)$, the simultaneous geometric group over $k(X)$ of
$ f(Q_i)=f(P)+s_i quad (1<=i<=r) $
is $S_49^r$. One may include the residual at shift zero as a further independent $S_48$ factor.

#sub[Proof of independence]
First use a free target variable $t$ in place of $f(P)$ and include shift zero. The sign subextensions have branch sets $B-s_i$. These sets are linearly independent as parity vectors. Indeed the subgroup of the additive field generated by the finitely many entries and shifts is free abelian of finite rank. Its group algebra over $bb(F)_2$ is a Laurent polynomial domain. The sum of the monomials for $B$ times the sum of the monomials for any nonempty selection of negative shifts cannot vanish. Hence the quadratic characters are independent, by their ramification.

Induct on the number of covers. The intersection of the next splitting field with the previous compositum is Galois with group a quotient of $S_49$. Any nontrivial such quotient has a quotient of order two. The resulting sign field would be contained in the earlier compositum, whose quadratic characters are products of its signs. This is impossible. Thus the product is direct. Passing to $k(X)$ fixes one sheet of the zero factor and proves the assertion.

#sub[The arithmetic reduction]
For rational generating tuples restrict first to a dense open where the model and $f$ spread. Dropping tuples with $f(P)=infinity$ costs a proper subset. Competitors at infinity lie in one fixed proper restriction and contribute a thin set by the previous study. For all other pairs $s=f(Q)-f(P)$ is rational. The residual at zero and any finite choice of nonzero shifts give a thin exceptional set. Each nonzero shift gives a degree-49 cover over the generic supplied tuple.

#caption[For exactness, one may keep all special fibres of the equations on the good family. A fixed shift has finite fibres, so any extra nondominant loci have proper image. The rational shifts form a countable set. Thinness is only closed under finite unions in general.]
#br()
#top([13. Recovering a compatible explanation],[A separate algorithm when the shape of the first transformed row is supplied.])
A shape is an ordered row modulo one common projective change of coordinate. With the lower shape represented by $u_0,...,u_7$, write $U_j=alpha+1/(u_j-t)$ up to scaling. The remaining variables are $t,alpha,s$. Six cross ratios of the top row satisfy
$ y_i=((x_i-x_(i-1))(x_(i+2)-x_(i+1)))/((x_(i+1)-x_(i-1))(x_(i+2)-x_i))=(U_i^2-s)/((U_(i-1)+U_i)(U_i+U_(i+1))). $
Fixing $U$ and varying $s$ describes a line. The following table gives the generic degree from three prescribed cross ratios. Gaps are the differences of their sorted indices, up to reversal.

#tab((1.45fr,1fr,1fr,1fr),th[Index gaps],th[Triples],th[Degree],th[With a fourth],
 [1, 1],[4],[3],[1],
 [1, 2],[6],[7],[1],
 [1, 3 or 1, 4],[6],[8],[1],
 [2, 2],[2],[14],[1],
 [2, 3],[2],[15],[1])
#sub[Computation]
Set $z=2alpha$, $w=alpha^2-s$. With $t$ fixed, solve three linear equations for $z,z^2,w$ treated as independent. Enforce the square identity, discard forbidden roots and impose the fourth equation by a polynomial gcd. The generic gcd is linear by separation of all regular roots. Then substitute back. One may use four consecutive ratios, hence seven consecutive top entries, together with the prescribed lower shape. The recovered object is normalized up to the common projectivity fixed by three top entries. In the exact rational example in #raw("matching/recover.py"), all 15 four-element subsets recover $(t,alpha,s)=(2,3,5)$ and both withheld coordinates.

#sub[Pairs of explanations]
For two independent lower shapes the projection from the eight-dimensional main pair component to their product has degree $d$ with $5<=d<=1376$. The lower bound uses five transverse matches. The upper bound sums the products of complementary triple degrees. Both proofs, a common-conic inversion and all sixty fourth-coordinate tests are in #raw("matching/").

#caption[This projection forgets the observations. The projection relevant to rational identifiability retains one entire generating tuple and has one-dimensional fibres.]
#br()
#top([14. Numerical fibres and further checks],[Three conclusions with different quantifiers.])
#sub[Individual numerical rows]
Specialize to a good rational row with absolutely simple Jacobian, gonality 49 and a degree-49 projection over $QQ$. The proof of Theorem 3 gives finitely many algebraic points of degree at most 48 in total and infinitely many of degree 49. The assertion also holds outside a thin set of rational rows. Indeed apply the geometric endomorphism specialization statement recorded by Masser [9] to the family over the row space. Gonality cannot fall on a suitable open, by properness of the relative Picard varieties and the closed condition $h^0>=2$ in degrees below 49. The projection spreads over an open. The same argument works over the rational generating space by applying specialization there directly.

#sub[What finiteness does and does not give]
For each such row the low-degree set is finite. Over the generic field of a supplied tuple there are also finitely many low-degree points. The second assertion controls the closures of those points across specializations. It does not force every rational point appearing on a numerical fibre to come from one of the closures. A newly appearing point may arise when a degree-49 fibre splits. The unrestricted Hilbert-generic uniqueness problem is still open in this analysis.

#sub[Separate computation for four layers]
The supplemental valuation test uses commuting transfer matrices at a double root of the third axis. It treats the leading valuation as unknown. It checks all admissible gaps between successive nonzero reductions. Totals from nine inputs at the prime 19 are shown below.

#tab((2fr,1fr,1.1fr),th[Stage],th[Paths],th[Case–axis pairs],
 [First corrections],[36,514],[1,868],
 [Isolated roots],[31,527],[1,230],
 [All gaps],[28,755],[1,072])
All eight known simple paths survive. The smallest remaining number of first axes is 109. A surviving path need not lift. This calculation gives necessary conditions and does not certify a complete thirteen-observation fibre.

#caption[File guide for the separate computation. See #raw("depth4/SCALE.md") for the proof, and #raw("depth4/verification.log") for each input. No part of the three-layer argument relies on these counts.]
#br()
#top([15. Replication and references],[The proofs above are specific to this family. The sources below supply the general methods.])
Run #raw("python verify.py") in the unpacked directory with assertions enabled. This replays the new computations. The prior study travels as a separate archive with its own proofs and verification instructions. See #raw("README.md") for dependencies, the optional depth-four replay and the map of files.

#set text(size:11.3pt)
#set par(justify:false,spacing:.59em)
[1] Y. André. #link("https://journals.sns.it/index.php/annaliscienze/article/download/573/559/791")[On the Kodaira–Spencer map of Abelian schemes]. Ann. Sc. Norm. Super. Pisa Cl. Sci. 17 (2017), 1397–1416, §1.4. Description via the Hodge filtration and Gauss–Manin connection.

[2] D. Korotkin and V. Shramchenko. #link("https://arxiv.org/pdf/0909.0543")[Riemann–Hilbert problem for Hurwitz Frobenius manifolds, regular singularities]. §3.1, Rauch variational formulas. Section 3 above derives the needed local residue directly.

[3] R. Lazarsfeld and O. Martin. #link("https://w3.impa.br/~olivier.martin/paper7.pdf")[Measures of association between algebraic varieties, II. Self-correspondences]. Épijournal de Géométrie Algébrique, special volume (2023), article 10. A comparison for the scalar correspondence method. We prove the required statement for this curve.

[4] B. Conrad. #link("https://virtualmath1.stanford.edu/~conrad/papers/Kktrace.pdf")[Chow’s $K slash k$-image and $K slash k$-trace, and the Lang–Néron theorem]. Corollary 7.2, finite generation over finitely generated fields.

[5] B. Mazur. #link("https://math.unm.edu/~buium/Mazurmordelllang.pdf")[Abelian Varieties and the Mordell–Lang Conjecture]. MSRI Publications 39 (2000), Theorem 3.1 and §7, absolute Mordell–Lang in characteristic zero.

[6] B. Kadets and I. Vogt. #link("https://arxiv.org/pdf/2208.01067")[Subspace configurations and low degree points on curves]. §2, the Abel map and Mordell–Lang for low-degree points.

[7] J.-P. Serre. #link("https://indico.math.cnrs.fr/event/11410/attachments/4760/7351/SerreTopicsGaloisTheory.pdf")[Topics in Galois Theory], Definition 3.1.1 and §3.4, thin sets and Hilbert irreducibility.

[8] D. Abramovich. #link("https://arxiv.org/pdf/alg-geom/9604024")[A high fibered power of a family of varieties of general type dominates a variety of general type]. Theorem 0.2.

[9] D. W. Masser. #link("https://www.numdam.org/item/10.24033/bsmf.2288.pdf")[Specialization of endomorphism rings of abelian varieties]. Bull. Soc. Math. France 124 (1996), 457–476. See the discussion of Serre and Noot on thinness in the introduction.

#br()
#top([References to related preprints],[Published preprints by the same author.])
[10] G. M. N. Guimarães. #link("https://doi.org/10.5281/zenodo.25688384")[One more term identifies an ordered chain of rational differences]. Zenodo, 2026, version 1.0.0. DOI #link("https://doi.org/10.5281/zenodo.25688384")[10.5281/zenodo.25688384].

[11] G. M. N. Guimarães. #link("https://doi.org/10.5281/zenodo.25724338")[Arithmetic Identifiability of Ordered Rational Difference Chains]. Zenodo, 2026, version 1.0.0. DOI #link("https://doi.org/10.5281/zenodo.25724338")[10.5281/zenodo.25724338].

[12] G. M. N. Guimarães. #link("https://doi.org/10.5281/zenodo.25724452")[Gonality, Rigidity and Rational Points for Ordered Difference Chains]. Zenodo, 2026, version 1.0.0. DOI #link("https://doi.org/10.5281/zenodo.25724452")[10.5281/zenodo.25724452].

[13] G. M. N. Guimarães. #link("https://doi.org/10.5281/zenodo.25727710")[The generic Mordell–Weil group of an ordered difference chain]. Zenodo, 2026, version 1.0.0. DOI #link("https://doi.org/10.5281/zenodo.25727710")[10.5281/zenodo.25727710].

[14] G. M. N. Guimarães. #link("https://doi.org/10.5281/zenodo.25728779")[Rational identification and height selection for ordered difference chains]. Zenodo, 2026, version 1.0.0. DOI #link("https://doi.org/10.5281/zenodo.25728779")[10.5281/zenodo.25728779].

#caption[Preprint, Version 1.0.0, prepared with OpenAI ChatGPT assistance in computation, proof development and writing. Exact scripts check finite certificates. The geometric deductions require independent mathematical review.]
