# First corrections for the original thirteen-entry example

This test uses **the indicated integer representatives modulo 361**, including a zero first correction digit at every input position.

    2 11 4 9 13 14 12 5 8 3 1 15 6

It concerns this particular lift only. Other lifts of the same residues can behave differently. Run `python jet.py` after reproducing the scan in the same temporary directory as the script and `data19.txt`. It reads `full19.txt` and `orbits19.txt`, then writes `filtered19.txt`. The two flags in the scan mark the use of at least one undefined output pair at the second and third axes, respectively.

| Necessary tests imposed in order | Residue paths remaining |
|---|---:|
| Initial projective enumeration with all terminal completions | 14,746 |
| Linearized incidence on every edge | 14,742 |
| Linearized terminal shifts and reversals | 6,645 |
| First corrections of each repeated label | 3,511 |

The last set has 197 distinct first axes. No uniqueness conclusion follows from these counts. In fact the single path with fully defined outputs and ten distinct terminal values, indexed by (82,323,39), fails the terminal linearization for the indicated input lift. This illustrates why a count confined to the nondegenerate residue chart can be misleading. The counts concern residue paths, without weighting by the number of possible first corrections or certifying any lifts to higher precision.

## Edge equations

Use homogeneous pairs (u,v) for the value u/v. At finite residues choose (x+19e,1), and at infinity choose (1,19e). Fix one unit coordinate of each axis and add unknown multiples of 19 to the other two. For endpoints (u,v), (w,d) and an output (t,h), the incidence equation is

    h [a v d + b(u d + v w) + c u w] − t(v w − u d) = 0.

Take the value on the chosen representatives divided by 19, add its gradient paired with the unknown digits, and reduce modulo 19. This is necessary even if both expressions defining the output vanish at the residue point. The function `local` returns the coefficients and constant in precisely this order. Column zero contains the constant. Columns 1 through 6 are the three pairs of axis digits. Columns 7 through 18, 19 through 29, and 30 through 39 are the successive row digits.

## Additional constraints on the terminal row

For a projective orbit equivalent to λ^i, a shift i↦i+h is realized by multiplication by λ^h. A reversal i↦h−i is realized by z↦λ^h/z. Thus pairs in a shift satisfy the same nonzero bilinear relation on two projective lines. Pairs in a reversal satisfy a symmetric bilinear relation. These facts are invariant under a simultaneous projectivity. They give relations over the local field even if diagonalization requires an extension, since the condition is the existence of a kernel of a matrix over that local field.

For terminal entries (u,v), (t,r) take matrix rows (v r, u r, v t, u t) for a shift or (v r, u r+v t, u t) for a reversal. Test each shift from 1 to 6 and each reversal with h from 4 to 14 on all its available pairs. A matrix with n columns and rank n−1 at the reduction specifies a single projective vector of coefficients. Fix a nonzero coordinate at one. A primitive exact kernel vector must then admit the normalized lift. The same first correction rule applies, with n−1 extra unknowns local to this relation. Eliminate the extra unknowns before merging the equations for the terminal digits. If the rank is lower, skip this relation. This is an exclusion test.

Finally apply the independent projective changes of Section 6 of `ALTERNATIVE.md`. For a repeated label, first corrections have a common finite affine chart, and all positions outside its cluster become infinity. The list of allowed residue patterns is invariant under translations and nonzero scalings. Representatives can therefore be selected by requiring the first finite entry to be zero and the first different finite entry to equal one. Each representative gives equations for a two-dimensional span containing the correction vector, allowing constant corrections as well. If the only possibility is a constant, impose equality of all digits in the cluster. The code skips clusters with fewer than three positions. It enumerates the possible spans, keeping a path as soon as one combination is consistent. First-order conditions alone do not guarantee a lift.
