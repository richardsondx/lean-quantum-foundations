import Mathlib.Data.Real.Basic
import Mathlib.Tactic.Ring
import Mathlib.Tactic.Linarith

/-!
# lean-quantum-foundations, Tier 1 pilot

This library proves the Peres-Mermin parity argument at the
level of recorded values, and states the Kochen-Specker class
and the Gleason class as recorded schema forms in the same
file.

The proved layer is a finite parity argument. Nine recorded
values, written a b c d e f g h i in a 3 by 3 grid, each have
square 1, so each value is plus or minus 1. Six line product
facts hold with the Peres-Mermin signs: the three rows
a*b*c = 1, d*e*f = 1, g*h*i = 1, and the three columns
a*d*g = 1, b*e*h = 1, c*f*i = -1. The product of the six
line products is the product of the nine squares, which is
1. The product of the six right hand sides is -1. The two
products are the same number, so 1 = -1, which is false over
the reals. No assignment of recorded values meets the six
line facts. A companion result covers the all plus pattern:
with all six signs plus 1, the all ones assignment meets
the six line facts. No other sign pattern is checked in
this file.

The operator content of the Peres-Mermin square is not built
here. Which two qubit Pauli observables sit in the square,
that they commute along each line, and that the line operator
products are plus or minus the identity with these signs,
are GAP items. This file proves the parity argument at the
level of recorded values under the stated line facts, and
nothing more.

The stated layer is the foundations side. The
Kochen-Specker class (Kochen and Specker 1967) and the
Gleason class (Gleason 1957) are stated as recorded schema
forms with named parameters. Each one is labelled a recorded
schema form in its docstring. No Hilbert space, no projection
observable, and no density operator is built here. That layer
is the GAP step.

Neither Physlib nor Mathlib holds a quantum foundations file
in this field. The Gleason hits in Mathlib are not the
Gleason theorem of 1957. One hit cites Jonathan Gleason on
Haar measure, a different author. Two hits concern Andrew
Gleason, the author of the 1957 theorem, on projective
topological spaces, a different result. The
one hidden variable hit in Mathlib is header prose in the
algebraic CHSH file. The audit is in the expansion run
workspace, file evidence/audit-v5.txt.

The OpenRSI problem class this library records: quantum
foundations and interpretation, 11 Commons problems in the
OpenRSI Commons data. The collapse model, macroscopic
superposition, pilot wave, and psi-ontic model classes are
named in that Commons data and in the audit notes in the
gap file MISSING-LIBRARIES.md. This
file covers the Peres-Mermin parity part at the level above,
and states the Kochen-Specker and Gleason classes. GAP.md
names each gap.

This file proves the parity argument. It states recorded
schema forms of the Kochen-Specker class and the Gleason
class. It does not prove them. GAP.md names each gap.
-/

namespace QuantumFoundations

/-- One Peres-Mermin recorded value set: nine real values in
a 3 by 3 grid, nine square facts (each square is 1), and six
line product facts with the Peres-Mermin signs. The rows are
a*b*c = 1, d*e*f = 1, g*h*i = 1. The columns are
a*d*g = 1, b*e*h = 1, c*f*i = -1. The line facts are stated
facts about recorded values. No operator content is in this
record. -/
structure PeresMerminValues where
  /-- Row 1, column 1. -/
  a : ℝ
  /-- Row 1, column 2. -/
  b : ℝ
  /-- Row 1, column 3. -/
  c : ℝ
  /-- Row 2, column 1. -/
  d : ℝ
  /-- Row 2, column 2. -/
  e : ℝ
  /-- Row 2, column 3. -/
  f : ℝ
  /-- Row 3, column 1. -/
  g : ℝ
  /-- Row 3, column 2. -/
  h : ℝ
  /-- Row 3, column 3. -/
  i : ℝ
  ha : a ^ 2 = 1
  hb : b ^ 2 = 1
  hc : c ^ 2 = 1
  hd : d ^ 2 = 1
  he : e ^ 2 = 1
  hf : f ^ 2 = 1
  hg : g ^ 2 = 1
  hh : h ^ 2 = 1
  hi : i ^ 2 = 1
  row1 : a * b * c = 1
  row2 : d * e * f = 1
  row3 : g * h * i = 1
  col1 : a * d * g = 1
  col2 : b * e * h = 1
  col3 : c * f * i = -1

/-- A recorded schema form of the Kochen-Specker class.
`Observable` is a parameter, a type that stands for the
projection observables on a Hilbert space of dimension at
least 3. `Functional` is a parameter, a predicate on value
assignments that marks the ones that respect the functional
relations among the observables. The schema says no value
assignment respects the functional relations. No Hilbert
space and no projection observable is built here. That layer
is the GAP step. This file does not prove this statement.
Source: Kochen and Specker, The problem of hidden variables
in quantum mechanics, Journal of Mathematics and Mechanics
17 (1967). -/
def KochenSpeckerStatement
    (Observable : Type*)
    (Functional : (Observable → ℝ) → Prop) : Prop :=
  ¬ ∃ v : Observable → ℝ, Functional v

/-- A recorded schema form of the Gleason class.
`ProjMeasure` is a parameter, a type that stands for the
probability measures on the projections of a Hilbert space
of dimension at least 3. `FromDensity` is a parameter, a
predicate that marks the measures that come from a density
operator. The schema says each such measure comes from a
density operator. No Hilbert space, no projection lattice,
and no density operator is built here. That layer is the GAP
step. This file does not prove this statement. Source:
Gleason, Measures on the closed subspaces of a Hilbert
space, Journal of Mathematics and Mechanics 6 (1957). -/
def GleasonStatement
    (ProjMeasure : Type*)
    (FromDensity : ProjMeasure → Prop) : Prop :=
  ∀ μ : ProjMeasure, FromDensity μ

/-- The Peres-Mermin parity step: the product of the six
line products equals the product of the nine squares, and
so equals 1. Each of the nine values occurs in exactly two
lines, one row and one column, so the rearrangement is a
ring identity. -/
theorem peres_mermin_parity (v : PeresMerminValues) :
    (v.a * v.b * v.c) * (v.d * v.e * v.f)
      * (v.g * v.h * v.i) * (v.a * v.d * v.g)
      * (v.b * v.e * v.h) * (v.c * v.f * v.i) = 1 := by
  have hfact : (v.a * v.b * v.c) * (v.d * v.e * v.f)
      * (v.g * v.h * v.i) * (v.a * v.d * v.g)
      * (v.b * v.e * v.h) * (v.c * v.f * v.i)
      = (v.a ^ 2) * (v.b ^ 2) * (v.c ^ 2) * (v.d ^ 2)
        * (v.e ^ 2) * (v.f ^ 2) * (v.g ^ 2) * (v.h ^ 2)
        * (v.i ^ 2) := by ring
  rw [hfact, v.ha, v.hb, v.hc, v.hd, v.he, v.hf, v.hg,
    v.hh, v.hi]
  norm_num

/-- The Peres-Mermin result at the level of recorded values:
no recorded value set meets the six line facts with the
Peres-Mermin signs. The product of the six line products is
1 by `peres_mermin_parity`. The same product is -1 by the
six line facts. So 1 = -1, which is false over the reals.
Sources: Peres, Incompatible results of quantum
measurements, Physics Letters A 151 (1990), and Mermin,
Simple unified form for the major
no-hidden-variables theorems, Physical Review Letters 65
(1990). The operator
content of the square is a GAP item. This theorem is about
recorded values under the stated line facts. -/
theorem peres_mermin_no_assignment (v : PeresMerminValues) :
    False := by
  have h1 := peres_mermin_parity v
  have h2 : (v.a * v.b * v.c) * (v.d * v.e * v.f)
      * (v.g * v.h * v.i) * (v.a * v.d * v.g)
      * (v.b * v.e * v.h) * (v.c * v.f * v.i) = -1 := by
    rw [v.row1, v.row2, v.row3, v.col1, v.col2, v.col3]
    norm_num
  rw [h2] at h1
  norm_num at h1

/-- The all plus pattern has an assignment: with all six
line signs plus 1, a recorded assignment exists. The all
ones assignment has each square 1 and meets the six line
facts when the last column sign is +1 in place of -1. So
the product argument gives no contradiction for the all
plus sign pattern, and the single minus sign in the
Peres-Mermin pattern is what forces the contradiction.
No other sign pattern is checked in this file. -/
theorem all_plus_assignment_exists :
    ∃ a b c d e f g h i : ℝ,
      a ^ 2 = 1 ∧ b ^ 2 = 1 ∧ c ^ 2 = 1 ∧ d ^ 2 = 1
        ∧ e ^ 2 = 1 ∧ f ^ 2 = 1 ∧ g ^ 2 = 1 ∧ h ^ 2 = 1
        ∧ i ^ 2 = 1
        ∧ a * b * c = 1 ∧ d * e * f = 1 ∧ g * h * i = 1
        ∧ a * d * g = 1 ∧ b * e * h = 1
        ∧ c * f * i = 1 := by
  use 1, 1, 1, 1, 1, 1, 1, 1, 1
  exact ⟨by norm_num, by norm_num, by norm_num, by norm_num,
    by norm_num, by norm_num, by norm_num, by norm_num,
    by norm_num, by norm_num, by norm_num, by norm_num,
    by norm_num, by norm_num, by norm_num⟩

end QuantumFoundations

#print axioms QuantumFoundations.peres_mermin_parity
#print axioms QuantumFoundations.peres_mermin_no_assignment
#print axioms QuantumFoundations.all_plus_assignment_exists
