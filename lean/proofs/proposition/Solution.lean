-- trureturing-ref: 5f1bb01d92f79c036c93b564d2a7931573620ef4
import Target
import D5.S3.Combinatorics.InversionSeq.InversionSeqClass152

open D5.S3.Combinatorics
open D5.S3.Combinatorics.InversionSeq

private theorem class152_occurs_iff (pattern word : List ℕ) :
    CallanMansourClass152.occurs pattern word ↔ Nonnesting.NonnestingDefs.Occurs pattern word := by
  unfold CallanMansourClass152.occurs Nonnesting.NonnestingDefs.Occurs
    Nonnesting.NonnestingDefs.letters ArrowWilfDefs.Contains
  constructor
  · rintro ⟨values, hincreasing, hmem, hsublist⟩
    exact ⟨values, hincreasing, hmem, hsublist, by simp⟩
  · rintro ⟨values, hincreasing, hmem, hsublist, _⟩
    exact ⟨values, hincreasing, hmem, hsublist⟩

private theorem class152_avoiders_eq (length : ℕ) (patterns : List (List ℕ)) :
    CallanMansourClass152.avoiders length patterns = InversionSeqDefs.avoiders length patterns := by
  ext word
  simp only [CallanMansourClass152.avoiders, InversionSeqDefs.avoiders, Set.mem_setOf_eq,
    InversionSeqDefs.IsInversionSeq, class152_occurs_iff]

theorem wishpool_solution : wishpool_target_prop := by
  unfold wishpool_target_prop
  intro length
  simpa only [class152_avoiders_eq] using (InversionSeqClass152.result length)
