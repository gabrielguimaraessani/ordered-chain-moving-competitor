# A local certificate at the dimension length, without knowing the degree

Let T be the rational open of regular parameter tuples for a fixed depth k, with n=3k+1, and p:T→B the n-entry observation map. Assume it is dominant and generically finite in characteristic zero. Assume that for a generic tuple the first projective axis and the n entries determine the entire tuple rationally. The latter holds when the lower row is birationally identifiable at n−1. These are precisely the inputs used below from the earlier complex argument. This is a sufficient criterion at any fixed k. Its hypotheses about finite test data have to be checked. We do not assume that such data always exist.

## 1. Local uniqueness is enough

Suppose that a nonempty open ball of tuples in T(Q_l), for one prime l, has the following property. For each tuple in this ball with genericity exclusions from a fixed proper algebraic subset removed, there is no distinct first projective axis of a regular Q_l-chain in the same generic chart over those observations. Then the rational generating tuples admitting another rational regular explanation lie in a thin set.

Indeed, after shrinking B, take the finite étale cover given by T and remove the images of the nongeneric source points. Every degree-one off-diagonal component over T would give rational formulas over Q for a distinct tuple with identical observations. Its second projection is dominant as well, by finiteness and dimension. Thus it would supply a competing tuple on a dense algebraic open, with different first axis by the birational assumption. Any nonempty l-adic open ball of a rational affine chart is Zariski dense, by the univariate root bound in successive coordinates. This is impossible. Every component which dominates T therefore has degree at least two, proving the thin-set assertion directly by the definition in Serre, Topics in Galois Theory, Section 3.1. The same proof works with uniqueness of the full tuple on this ball, in which case the first-axis birational assumption is unnecessary.

## 2. A finite sufficient test

Choose a nonsingular integral input tuple reducing at l to regular data. Use a finite list of homogeneous integral identities in the candidate axis and the observations that hold on the generic graph, and include an arbitrary integral nonzero scale for each axis by taking primitive representatives. Two simple conditions suffice.

1. Every possible rational competitor reduces to the same first projective axis as the chosen tuple. A test on F_l may overestimate the set of possible reductions, provided its projection to the first axis is a singleton.
2. Two necessary equations in the two first-axis chart coordinates have Jacobian determinant a unit at this solution. Alternatively the entire list of successive axes is unique in the finite test and a square subsystem in their chart coordinates has unit determinant. Each required intermediate projective output in this chart must be defined at the reduction.

For tuples with the prescribed reduction, an integral solution in that residue class of the selected square subsystem is unique if it exists. Indeed if two solutions first differ modulo l^(a+1) for a≥1, divide their difference by l^a. Taylor expansion of the equations modulo l^(a+1) gives a nonzero vector in the kernel of the reduced Jacobian. This proves the assertion without enumerating any extension-field solutions. In the second test, the axes and terminal orbit give the tuple uniquely on the generic chart. This follows by transporting each next axis back through the preceding common projectivity, and recovering the last projectivity from three transitions with distinct sources. The initial values are forced by the observations and successive differences.

For the first version a conceptual finite supply of identities is the homogeneous ideal of the projective lower-row closure, formed over Q, cleared of denominators and evaluated at the polarized linear forms of the first axis. One need not assume reduction of a chosen generating set cuts out precisely the special fibre. A superset still gives a valid positive certificate. The second version admits a direct finite test below.

## 3. Propagating all axes, including points of indeterminacy

For projective entries [x:y] and [u:v] with affine values y/x and v/u, use the next projective value

    [xv−yu : a xu+b(xv+yu)+c yv]

for an axis [a:b:c]. On the generic locus this polarized expression differs by a common projectivity from the actual difference. Indeed its affine value is b+a/T for T with coefficients (2b/a,c/a) on the original chart. The projectivity-transport identity for quadratic vector fields transports every later axis. Work over Q_l first, transporting on the generic locus before reduction. A primitive representative exists for every transported axis and every entry, regardless of whether the transporting matrices remain invertible modulo l.

At each of the first k−1 layers enumerate all projective axes over F_l. If an output pair reduces to a nonzero pair it determines the next entry. If it reduces to (0,0), allow every point of the residue projective line for this output independently. This overcounts possible lifts and so is safe for exclusion. Positions with zero first coordinate but nonzero second coordinate are infinity. Omitting the free outputs, repeated entries, degenerate axes or points at infinity could invalidate the test. A competing chain defined by rational formulas on a dense open has generic last orbit and admits all these operations after the open is shrunk. The last row, of length h=n−k+1, is a common projectivity of an orbit of a Möbius map.

## 4. A strong necessary test on the last row

Suppose l>h. Over a finite extension of Q_l a generic terminal orbit has the form M(λ^j) for j=0,…,h−1, with λ nonzero and no repeated powers. This follows by diagonalizing the projectivity over the extension and absorbing the initial value in M. Repeated eigenvalues and finite periods of length below h are proper algebraic exceptions. Denote the reduced entries by w_j. The following list is necessary, with no requirement that a particular accepted pattern lift.

* A constant list is allowed.
* A list of exactly two labels is allowed if it has a single cut into two constant blocks, or if one of the labels occurs exactly on a residue class modulo some integer 2≤r≤h. The latter includes singletons.
* For at least three labels, accept the following possibilities.
  * The list is an actual orbit of an invertible projectivity over the residue field.
  * The list consists of a nonempty constant block A, one entry B, and a nonempty constant block C with all three values distinct.
  * For some 2≤r<h, all labels outside one residue class i mod r have the same value A. Inside that class the list is N(0),N(1),…,N(s−1) in index order for a projectivity N with N(∞)=A. Here s is the class size. In particular these entries are distinct and avoid A.

All tests can be made over F_l. An invertible orbit with at least three labels has distinct first three entries. If h≥4 its projectivity is determined over F_l by three transitions. In the last pattern, A and the first two internal values determine N over F_l. To test that pattern one can send A to infinity and check constant nonzero successive differences inside the class.

### Proof of the list

Scale the matrix of M to integral entries with at least one unit over a finite valuation extension. Its reduction is either invertible, preserving projective distinctions, or has rank one. In the latter case every residue label except possibly its kernel maps to the same constant. The argument may be repeated after a source change of coordinate.

Suppose first λ is a unit. Write r for the order of its reduction. If r≥h all h entries reduce distinctly before applying M, so either there is an actual orbit or at most one exceptional label. If r=1, replace λ^j by (λ^j−1)/(λ−1). These values reduce to the distinct integers j. Thus the same alternatives apply, with the invertible case a translated arithmetic progression up to projectivity.

For 2≤r<h, reduction before M partitions the indices into residue classes modulo r. Invertible reduction gives an actual orbit. For rank-one reduction all indices outside at most one class have a common value A. If the exceptional class is represented by i, put

    z = (λ^j/λ^i−1)/(λ^r−1).

The labels j=i+ar in that class now have distinct residues a, since l>h. Every outside label has residue infinity. Write the original target map as a projectivity of z and normalize its matrix again. Invertible reduction gives the last pattern in the list, including a possible singleton. For rank one with a finite kernel, at most one internal index differs from A. For rank one with kernel infinity, all internal entries coincide and all outside entries already had the common value A. This proves the unit case.

If λ is a nonunit, invert when necessary so its valuation is positive. Write the homogeneous image vector as U λ^j+V with two fixed nonzero columns. Compare the minimum component valuations v(U)+j v(λ) and v(V). Strict inequalities give constant reduced images on an initial and a final block. Equality can happen at only one index and its value may be arbitrary. This gives exactly the allowed cut, singleton or three-block alternatives.

## 5. Scope

This method gives no information about the number or permutation group of geometric sheets. It needs no complete degree computation and admits other valid necessary conditions in place of the orbit test. Failure to obtain a singleton in a finite overestimate is inconclusive. A single regular solution alone, without exclusion of other possible projective reductions and local uniqueness, is insufficient.

## 6. A higher-precision refinement for singular residue candidates

One may apply the same necessary orbit test to each repeated residue label individually. For a finite label A, choose an integral representative a. On the exact terminal list use the projectivity

    z ↦ (z−a)/l.

Every position away from A now reduces to infinity, while positions in A reduce to their first correction digits. For A at infinity first apply inversion. The resulting list must satisfy Section 4, because the projectivity is common to the entire list. This works for each cluster separately and recursively at any depth. It is a necessary condition even though these separate tests need not be jointly sufficient.

At precision two this becomes a finite collection of affine linear tests. Fix the residue of each projective axis and of each intermediate row position, branching on indeterminate outputs. In each chart lift the coordinates by unknown multiples of l, fixing the unit coordinate at one. For every intermediate step cross-multiply its designated output against the two homogeneous expressions in Section 3, including where they both vanish modulo l. Divide by l and reduce modulo l. The equations are affine linear in the correction digits. This is valid at a zero pair as well, since only a necessary equation is imposed. For the initial observations one may prescribe the first corrections, choosing an open ball on which the actual generating tuple produces them.

For the terminal cluster I of a chosen label, precompute every allowed list in Section 4 with infinity exactly on the complement of I. Keep the restrictions to I up to a common affine change of coordinates. Each nonconstant representative v allows precisely corrections of the form u·1+t·v with t nonzero by this particular test. For a weaker linear test one may allow t=0 as well. A constant representative contributes the constant subspace. Combine these linear constraints over all clusters with the intermediate equations and discard an axis list if every resulting system is inconsistent. Thus the number of possible correction digits need not be explored by a full Cartesian product. The constructions preserve the one-sided implication needed for exclusion.

## 7. A variant using more than one local field

There is a useful relaxation of the singleton test. On a common open of the base the generically finite observation map is finite étale and every rational deck transformation acts regularly. Indeed the field automorphism group is finite, so a finite number of exceptional loci suffices. Remove their images and also the images of the proper fixed loci of all nonidentity deck transformations. On every remaining local fibre the deck group acts freely on local points, since its maps are defined over the rationals. Hence its order divides the number of local points.

Consequently one may certify exact positive local counts on several nonempty open balls, possibly at different primes. If the greatest common divisor of these counts is one, the rational deck group is trivial. This implies thinness of the ambiguous rational tuples by the degree-one argument in Section 1. The balls intersect the requisite good open by Zariski density. Local counts must include every admissible lift and exclude spurious paths. In particular the surviving path counts in replay.log cannot be used in this gcd test. The nine examples are tests of the filters, with no exact unrestricted count.
