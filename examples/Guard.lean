/- Original teaching lab: validate a register-bank address before issuing a write. -/
namespace RegisterBank

def guard (limit addr : Nat) : Option (Fin limit) :=
  if h : addr < limit then some ⟨addr, h⟩ else none

-- The checked result carries a witness of the bound, and it names the
-- original address. The proof works for every natural limit and address.
theorem guard_exact {limit addr : Nat} {i : Fin limit}
    (issued : guard limit addr = some i) : i.val = addr := by
  by_cases h : addr < limit
  · rw [guard, dif_pos h] at issued
    exact (congrArg Fin.val (Option.some.inj issued)).symm
  · rw [guard, dif_neg h] at issued
    cases issued

-- Extract a proof term from the issued index, with no search or test.
theorem guard_inRange {limit addr : Nat} {i : Fin limit}
    (issued : guard limit addr = some i) : addr < limit :=
  guard_exact issued ▸ i.isLt

-- For completeness, every in-range request is accepted.
theorem guard_accept (limit addr : Nat) (h : addr < limit) :
    guard limit addr = some ⟨addr, h⟩ := by
  rw [guard, dif_pos h]

#print axioms guard_exact
#print axioms guard_inRange
#print axioms guard_accept

end RegisterBank

def main : IO Unit := do
  for addr in [0, 3, 4] do
    match RegisterBank.guard 4 addr with
    | some i => IO.println s!"{addr}: accepted index {i.val}"
    | none => IO.println s!"{addr}: rejected"
