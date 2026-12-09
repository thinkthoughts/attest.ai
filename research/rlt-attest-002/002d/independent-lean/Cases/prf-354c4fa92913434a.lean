import Sanctions.Rules.Sanctions.OwnedByListed
open Sanctions.Schema
open Sanctions.Rules.Sanctions.OwnedByListed

namespace Case_c9f9a561b5af
def snap : Snapshot :=
  { engagements := [
    { vendor := "V-CLEAN", contractRef := "C-200", factId := "eg-2", recordedAt := "2026-10-01T00:00:00.000004", retractedAt := none, source := "procurement:2026-q4" }],
    ownerships := [
    { owned := "V-CLEAN", owner := "PARENT-Y", factId := "ow-3", recordedAt := "2026-10-01T00:00:00.000005", retractedAt := none, source := "registry:de" }],
    listings := [
    { party := "PARENT-Y", factId := "ls-2", listStatus := .delisted, recordedAt := "2026-10-01T00:00:00.000006", regime := "EU", retractedAt := none, source := "list:eu" },
    { party := "PARENT-Y", factId := "ls-3", listStatus := .active, recordedAt := "2026-10-01T00:02:00.000001", regime := "UK-HMT", retractedAt := none, source := "list:uk" }],
    subject := "V-CLEAN" }
example : (Blocked snap) ↔ (Sanctions.Rules.Sanctions.OwnedByListed.Blocked snap) := Iff.rfl

theorem holds : Blocked snap :=
  ⟨{ vendor := "V-CLEAN", contractRef := "C-200", factId := "eg-2", recordedAt := "2026-10-01T00:00:00.000004", retractedAt := none, source := "procurement:2026-q4" },
   by decide,
   by decide,
   by decide,
   { party := "PARENT-Y", factId := "ls-3", listStatus := .active, recordedAt := "2026-10-01T00:02:00.000001", regime := "UK-HMT", retractedAt := none, source := "list:uk" },
   by decide,
   by decide,
   by decide,
   by decide⟩

end Case_c9f9a561b5af
#print axioms Case_c9f9a561b5af.holds
