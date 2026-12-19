import Target

theorem wishpool_disproof : ¬ wishpool_target_prop := by
  intro h
  have h0 := h 0 0 0 0 0 (by
    intro x _
    norm_num)
  have heq : (1 / 3 : ℝ) = 2 / 3 := by
    apply h0 (1 / 3) (2 / 3)
    · refine ⟨⟨by norm_num, by norm_num⟩, 1, by norm_num, Or.inl ?_⟩
      intro y _ _
      norm_num
    · refine ⟨⟨by norm_num, by norm_num⟩, 1, by norm_num, Or.inl ?_⟩
      intro y _ _
      norm_num
  norm_num at heq
