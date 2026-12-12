-- trureturing-ref: 0bfd2147cbda680ea2e9b4872abf86ad8ca7d1e5
import Target
import D5.S3.ConceptDynamics.GraphColoring.RoseWindow.RozmanSelfReverse

theorem wishpool_solution : wishpool_target_prop := by
  unfold wishpool_target_prop
  intro m ε hm hsign _hcongruence _hother
  have hno : ¬ rozmanHasSelfReverseLabeling m ε hm :=
    Rozman.no_paper_self_reverse_labeling m ε hm hsign
  exact ⟨hno, False.elim⟩
