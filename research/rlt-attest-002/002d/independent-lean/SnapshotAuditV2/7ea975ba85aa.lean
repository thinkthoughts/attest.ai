import Sanctions.Rules.Sanctions.OwnedByListed
open Sanctions.Schema
open Sanctions.Rules.Sanctions.OwnedByListed

namespace Case_7ea975ba85aa
def snap : Snapshot :=
  { engagements := [
    { vendor := "V-ACME", contractRef := "C-100", factId := "eg-1", recordedAt := "2026-10-01T00:00:00", retractedAt := none, source := "procurement:2026-q4" }],
    ownerships := [
    { owned := "V-ACME", owner := "HOLDCO", factId := "ow-1", recordedAt := "2026-10-01T00:00:00.000001", retractedAt := none, source := "registry:uk" },
    { owned := "HOLDCO", owner := "LISTED-X", factId := "ow-2", recordedAt := "2026-10-01T00:00:00.000002", retractedAt := none, source := "registry:cy" }],
    listings := [
    { party := "LISTED-X", factId := "ls-1", listStatus := .active, recordedAt := "2026-10-01T00:00:00.000003", regime := "OFAC-SDN", retractedAt := none, source := "list:ofac" }],
    subject := "V-ACME" }
example : (Blocked snap) ↔ (Sanctions.Rules.Sanctions.OwnedByListed.Blocked snap) := Iff.rfl

theorem holds : Blocked snap :=
  ⟨{ vendor := "V-ACME", contractRef := "C-100", factId := "eg-1", recordedAt := "2026-10-01T00:00:00", retractedAt := none, source := "procurement:2026-q4" },
   by decide,
   by decide,
   by decide,
   { party := "LISTED-X", factId := "ls-1", listStatus := .active, recordedAt := "2026-10-01T00:00:00.000003", regime := "OFAC-SDN", retractedAt := none, source := "list:ofac" },
   by decide,
   by decide,
   by decide,
   by decide⟩

end Case_7ea975ba85aa
#print axioms Case_7ea975ba85aa.holds


namespace RLTIndependent
def expected_7ea975ba85aa : Snapshot :=
  { engagements := [
    { vendor := "V-ACME", contractRef := "C-100", factId := "eg-1", recordedAt := "2026-10-01T00:00:00", retractedAt := none, source := "procurement:2026-q4" }],
    ownerships := [
    { owned := "V-ACME", owner := "HOLDCO", factId := "ow-1", recordedAt := "2026-10-01T00:00:00.000001", retractedAt := none, source := "registry:uk" },
    { owned := "HOLDCO", owner := "LISTED-X", factId := "ow-2", recordedAt := "2026-10-01T00:00:00.000002", retractedAt := none, source := "registry:cy" }],
    listings := [
    { party := "LISTED-X", factId := "ls-1", listStatus := .active, recordedAt := "2026-10-01T00:00:00.000003", regime := "OFAC-SDN", retractedAt := none, source := "list:ofac" }],
    subject := "V-ACME" }

theorem snapshot_correspondence_7ea975ba85aa :
  Case_7ea975ba85aa.snap = expected_7ea975ba85aa := by rfl

#print axioms snapshot_correspondence_7ea975ba85aa
end RLTIndependent
