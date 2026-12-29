# The First Moving Competitor for Ordered Difference Chains

**Gabriel Magalhães Nunes Guimarães** · [ORCID 0000-0001-6289-2233](https://orcid.org/0000-0001-6289-2233) · Preprint v1.0.0 · 2026-12-29

[Read the paper](degree-48.pdf) · [Typst source](degree-48.typ) · [Citation](CITATION.cff) · [License CC BY 4.0](LICENSE)

Repository: [https://github.com/gabrielguimaraessani/ordered-chain-moving-competitor](https://github.com/gabrielguimaraessani/ordered-chain-moving-competitor)

[![DOI](https://zenodo.org/badge/DOI/10.5281/zenodo.25749258.svg)](https://doi.org/10.5281/zenodo.25749258)

This version (v1.0.0) is archived on Zenodo. Version DOI: [10.5281/zenodo.25749258](https://doi.org/10.5281/zenodo.25749258). Concept DOI (all versions): [10.5281/zenodo.25749257](https://doi.org/10.5281/zenodo.25749257). Zenodo record: https://zenodo.org/records/25749258

Computer-assisted mathematical preprint prepared with OpenAI ChatGPT assistance in computation, proof development and writing. Exact scripts check finite certificates; the geometric proofs await independent mathematical review.

## The question

Nine independent observations determine a curve X of explanations by three ordered operations. Given a generic point P on that curve, what can be said about an algebraic second explanation? In this paper degree refers to the field of the whole second explanation over the field of the supplied data. Moving means that the output varies with P at fixed observations. The smallest moving degree is 48. The claim is not a count of rational solutions to numerical inputs.

Over the function field of the generating tuple, all points of degree at most 48 form a finite collection, without any restriction on the size of the formulas defining them. This implies a single thin exceptional set for all integral dominant competitor loci up to this degree. At degree 49 one has the rational shift problem in Sections 11 and 12. Unrestricted Hilbert-generic rational identification remains undecided.

## Prior circulation and relation to earlier work

A preliminary auxiliary copy of degree-48.pdf was previously circulated inside background/ of #18, Rational identification and height selection for ordered difference chains (DOI 10.5281/zenodo.25728779). An earlier version of this manuscript thus appeared as auxiliary material in the research bundle accompanying #18; the present paper isolates the correspondence-theoretic results and provides their proofs and reproducibility material. Version 1.0.0 preserves the mathematical content of that preliminary copy and adds publication metadata, related citations, and this disclosure.

The two main notes of #18 address rational identification at every depth and minimum-height selection at depth three.

Relation to #13 (Gonality, Rigidity and Rational Points for Ordered Difference Chains, DOI 10.5281/zenodo.25724452): the present paper uses the same nine-observation curve and takes from #13 its plane degree 56, genus 321, gonality 49, trivial automorphism group, restrictions on nets, and description of rational points over the observation field K and the marked field E = K(X). These geometric inputs are not new results of this paper. Building on them, the present paper studies algebraic correspondences and closed points of degree at most 48.

Relation to #16 (The generic Mordell–Weil group of an ordered difference chain, DOI 10.5281/zenodo.25727710): both papers present the infinitesimal period calculation and the scalar endomorphism test showing that the geometric endomorphism ring of the Jacobian is the integers. #16 computes Mordell–Weil ranks over the observation field and its constant extensions, and uses the endomorphism result to determine the effect of adding generic points. The present paper reproduces the endomorphism calculation with its certificates and uses it to classify moving algebraic correspondences and prove finiteness through degree 48; it does not recompute or rely on the Mordell–Weil rank values of #16.

### Related preprints

- #11, [One more term identifies an ordered chain of rational differences](https://doi.org/10.5281/zenodo.25688384), DOI [10.5281/zenodo.25688384](https://doi.org/10.5281/zenodo.25688384)
- #12, [Arithmetic Identifiability of Ordered Rational Difference Chains](https://doi.org/10.5281/zenodo.25724338), DOI [10.5281/zenodo.25724338](https://doi.org/10.5281/zenodo.25724338)
- #13, [Gonality, Rigidity and Rational Points for Ordered Difference Chains](https://doi.org/10.5281/zenodo.25724452), DOI [10.5281/zenodo.25724452](https://doi.org/10.5281/zenodo.25724452)
- #16, [The generic Mordell–Weil group of an ordered difference chain](https://doi.org/10.5281/zenodo.25727710), DOI [10.5281/zenodo.25727710](https://doi.org/10.5281/zenodo.25727710)
- #18, [Rational identification and height selection for ordered difference chains](https://doi.org/10.5281/zenodo.25728779), DOI [10.5281/zenodo.25728779](https://doi.org/10.5281/zenodo.25728779)
- #18 concept DOI (all versions): [10.5281/zenodo.25728778](https://doi.org/10.5281/zenodo.25728778)

## Scope

The paper distinguishes the observation field K = Q(x_0, ..., x_8) from the field E = K(X) of a supplied generic explanation. The shifted degree-49 questions are secondary to the main theorem. The separate depth-four tests are necessary conditions only, and surviving paths need not lift. The bound 1376 in matching/DEGREES.md is a distinct upper bound for a matching projection, replacing the coarser bound 5120, and is not asserted to be exact. Unrestricted rational uniqueness for numerical observations remains open.

## Getting started

The PDF is degree-48.pdf. The source is degree-48.typ. Run these commands in this directory with Python 3.12 and assertions enabled. The packages are pinned to the versions tested.

    python -m pip install -r requirements.txt
    python verify.py
    python build.py

The first verification command runs six scripts. Add the optional depth-four checks using the following command. It also requires GNU g++ supporting C++17 and may take several minutes.

    python verify.py --depth4

For just the nine depth-four cases run "python -B replay_obstruction.py" inside depth4. Pass a single case number from 0 to 8 to restrict that test. No external network, unpublished input, cached velocity array or precomputed plane polynomial is used for the new checks. Hashes cover the distribution before rebuilding.

    sha256sum -c SHA256SUMS

## Guide for a mathematical referee

* Sections 1–5 use the prior normalization and the two cusp identifications. Read period/NOTES.md first, then period/vari.py. This computation starts from the observations. The program verifies finite identities, ranks, units and adjoint conditions. It does not mechanize the geometric arguments about lifting, Hodge theory or degeneration.
* Sections 6–9 use the scalar endomorphism theorem, gonality and the exclusion of small nets. They are proofs. They do not infer irreducibility or genericity from a frequency of successful examples.
* Section 10 uses recovery/VARIATION.md, with the exact label test in verify_variation.py. The file includes the line-separation argument for all free degree-56 nets.
* Sections 11–12 use the earlier two simply branched degree-49 pencils and trivial automorphisms. In particular, the independence proof requires distinct shifts in characteristic zero.
* Section 13 uses matching/SHAPES.md for five transverse solutions and a first upper bound. The sharper upper bound 1376 is proved in matching/DEGREES.md. The latter file supersedes the coarse upper estimate 5120. The conic formulation is independent of the cross-ratio chart.
* Section 14 and depth4/SCALE.md deal separately with thirteen observations. The tests are necessary conditions. No assertion about all lifts of surviving paths is made.
* prior/nine-term-rigidity.zip is a historical snapshot of the supporting study for [#13](https://doi.org/10.5281/zenodo.25724452), retained unmodified. Status labels within that archive describe its earlier draft state. Unpack it separately to audit its proofs and recompute its certificates using its own instructions. All paths in Section 1 refer to that earlier archive. The new scripts do not invoke the old verification driver.

## Rational reconstruction example

Run "python -B recover.py" inside matching. The example generates a rational lower shape and a compatible top row by inverse updates. It checks 15 four-coordinate subsets and recovers 30 withheld values with exact rational arithmetic. For other data call recover(lower_row, indexed_ratios) in that module. Supply eight distinct finite lower entries and a dictionary with at least four distinct keys from 1 to 6. Use rational strings or integers. The result is (t, alpha, s) in the chart of Section 13 and the full dictionary of cross ratios. On changing the lower representative the chart parameters can change.

A successful call verifies consistency with the supplied coordinates. Generic uniqueness follows from the proof on its open locus. A special input may have additional solutions, including solutions in excluded charts. The script assumes a compatible two-layer shape and does not certify membership in the lower model. An inconclusive chart does not exclude a solution elsewhere.

## Citation and license

See [CITATION.cff](CITATION.cff) and [CITATION.bib](CITATION.bib).

This release is licensed under [Creative Commons Attribution 4.0 International (CC BY 4.0)](LICENSE).
