import Sanctions.Rules.Sanctions.OwnedByListed
open Sanctions.Schema
open Sanctions.Rules.Sanctions.OwnedByListed

namespace Case_6c47e6c849d6
def snap : Snapshot :=
  { engagements := [
    { vendor := "V-ACME", contractRef := "C-100", factId := "eg-1", recordedAt := "2026-10-01T00:00:00", retractedAt := none, source := "procurement:2026-q4" }],
    ownerships := [
    { owned := "V-ACME", owner := "HOLDCO", factId := "ow-1", recordedAt := "2026-10-01T00:00:00.000001", retractedAt := none, source := "registry:uk" }],
    listings := [
    ],
    subject := "V-ACME" }
example : (Blocked snap) ↔ (Sanctions.Rules.Sanctions.OwnedByListed.Blocked snap) := Iff.rfl

theorem fails : ¬ (Blocked snap) :=
  by decide

end Case_6c47e6c849d6
#print axioms Case_6c47e6c849d6.fails


namespace RLTIndependent
def expected_6c47e6c849d6 : Snapshot :=
  { engagements := [
    { vendor := "V-ACME", contractRef := "C-100", factId := "eg-1", recordedAt := "2026-10-01T00:00:00", retractedAt := none, source := "procurement:2026-q4" }],
    ownerships := [
    { owned := "V-ACME", owner := "HOLDCO", factId := "ow-1", recordedAt := "2026-10-01T00:00:00.000001", retractedAt := none, source := "registry:uk" }],
    listings := [
    ],
    subject := "V-ACME" }

theorem snapshot_correspondence_6c47e6c849d6 :
  Case_6c47e6c849d6.snap = expected_6c47e6c849d6 := by rfl

#print axioms snapshot_correspondence_6c47e6c849d6
end RLTIndependent
