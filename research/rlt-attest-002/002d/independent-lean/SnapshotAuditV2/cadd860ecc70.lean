import Sanctions.Rules.Sanctions.OwnedByListed
open Sanctions.Schema
open Sanctions.Rules.Sanctions.OwnedByListed

namespace Case_cadd860ecc70
def snap : Snapshot :=
  { engagements := [
    { vendor := "V-CLEAN", contractRef := "C-200", factId := "eg-2", recordedAt := "2026-10-01T00:00:00.000004", retractedAt := none, source := "procurement:2026-q4" }],
    ownerships := [
    { owned := "V-CLEAN", owner := "PARENT-Y", factId := "ow-3", recordedAt := "2026-10-01T00:00:00.000005", retractedAt := none, source := "registry:de" }],
    listings := [
    { party := "PARENT-Y", factId := "ls-2", listStatus := .delisted, recordedAt := "2026-10-01T00:00:00.000006", regime := "EU", retractedAt := none, source := "list:eu" }],
    subject := "V-CLEAN" }
example : (Blocked snap) ↔ (Sanctions.Rules.Sanctions.OwnedByListed.Blocked snap) := Iff.rfl

theorem fails : ¬ (Blocked snap) :=
  by decide

end Case_cadd860ecc70
#print axioms Case_cadd860ecc70.fails


namespace RLTIndependent
def expected_cadd860ecc70 : Snapshot :=
  { engagements := [
    { vendor := "V-CLEAN", contractRef := "C-200", factId := "eg-2", recordedAt := "2026-10-01T00:00:00.000004", retractedAt := none, source := "procurement:2026-q4" }],
    ownerships := [
    { owned := "V-CLEAN", owner := "PARENT-Y", factId := "ow-3", recordedAt := "2026-10-01T00:00:00.000005", retractedAt := none, source := "registry:de" }],
    listings := [
    { party := "PARENT-Y", factId := "ls-2", listStatus := .delisted, recordedAt := "2026-10-01T00:00:00.000006", regime := "EU", retractedAt := none, source := "list:eu" }],
    subject := "V-CLEAN" }

theorem snapshot_correspondence_cadd860ecc70 :
  Case_cadd860ecc70.snap = expected_cadd860ecc70 := by rfl

#print axioms snapshot_correspondence_cadd860ecc70
end RLTIndependent
