-- trureturing-ref: 5f1bb01d92f79c036c93b564d2a7931573620ef4
import Target
import D5.S3.Quantum.Foundation.FiniteKrausRepresentation
import D5.S3.QuantumChannels.PurelyNonUnitalEternalNonMarkovianity

open scoped ComplexOrder MatrixOrder
open D5.S3.Quantum.Foundation.FiniteKrausChannel.PhyslibLeaf (MatrixMap)
open D5.S3.QuantumChannels.CoPRelativeQuantumnessRefutation (IsCPTP)

private theorem cptp_iff_choi (A : MatrixMap (Fin 2) (Fin 2) ℂ) :
    IsCPTP A ↔ (MatrixMap.choi_matrix A).PosSemidef ∧
      ∀ X, (A X).trace = X.trace := by
  exact and_congr (MatrixMap.choi_PSD_iff_CP_map A) Iff.rfl

theorem wishpool_disproof : ¬ wishpool_target_prop := by
  unfold wishpool_target_prop
  intro h
  apply D5.S3.QuantumChannels.PurelyNonUnitalEternalNonMarkovianity.result
  intro Phi hCPTP hZero hPure hEternal
  refine h 2 (by decide) Phi (fun t ht => (cptp_iff_choi (Phi t)).mp (hCPTP t ht))
    hZero ?_ hEternal
  obtain ⟨hNonunital, hDivisible⟩ := hPure
  refine ⟨hNonunital, ?_⟩
  intro s t hs hst
  obtain ⟨V, hV, hComposition⟩ := hDivisible s t hs hst
  exact ⟨V, (cptp_iff_choi V).mp hV, hComposition⟩
