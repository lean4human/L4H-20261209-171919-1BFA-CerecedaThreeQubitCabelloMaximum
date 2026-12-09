-- trureturing-ref: 0bfd2147cbda680ea2e9b4872abf86ad8ca7d1e5
import Target
import D5.S3.Quantum.Entanglement.ThreeQubitCabelloRefutation

theorem wishpool_disproof : ¬ wishpool_target_prop := by
  intro h
  unfold wishpool_target_prop at h
  apply D5.S3.Quantum.Entanglement.ThreeQubitCabelloRefutation.result
  intro ψ up um dp dm hnorm _hEntangled hu hd h1 h2 h3 hq
  exact h.1 ψ up um dp dm ⟨hnorm, hu, hd, h1, h2, h3, hq⟩
