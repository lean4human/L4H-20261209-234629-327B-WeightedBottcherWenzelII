-- trureturing-ref: b253d330cf4d798996da941c53ba792e34f46e40
import Target
import D5.S3.Quantum.Matrix.WeightedBotcherWenzel

theorem wishpool_solution : wishpool_target_prop := by
  simpa only [wishpool_target_prop, WeightedBottcherWenzelII.weightedFrobeniusSq,
    WeightedBottcherWenzelII.frobeniusSq, WeightedBottcherWenzelII.SpectralExtrema,
    D5.S3.Quantum.Matrix.WeightedBotcherWenzel.claim,
    D5.S3.Quantum.Matrix.WeightedBotcherWenzel.weightedSq,
    D5.S3.Quantum.Matrix.WeightedBotcherWenzel.SpectralExtrema,
    D5.S3.Observer.HiddenFlow.ProjectionCommutatorIdentity.commutator, RHLinalg.frobSq]
    using D5.S3.Quantum.Matrix.WeightedBotcherWenzel.result
