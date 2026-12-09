-- trureturing-ref: e1232e1d7d19b06c360ba2a2ced25cdf56be908e
import Target
import D5.S3.Quantum.QuantumChannels.AncillaFreeTesterRobustnessEquality

theorem wishpool_solution : wishpool_target_prop := by
  intro y x j k _ _ _ _ _ _ _ _ _ _ _ _ ρ m n hρ hm hn
  exact D5.S3.Quantum.QuantumChannels.AncillaFreeTesterRobustnessEquality.result
    y x j k ρ m n hρ hm hn
