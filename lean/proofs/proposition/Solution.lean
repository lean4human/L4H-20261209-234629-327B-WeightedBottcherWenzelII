-- trureturing-ref: b253d330cf4d798996da941c53ba792e34f46e40
import Target
import D5.S3.Quantum.Matrix.WeightedBotcherWenzel

open Matrix
open scoped ComplexOrder
open D5.S3.Quantum.Matrix
open D5.S3.Observer.HiddenFlow.ProjectionCommutatorIdentity (commutator)

theorem wishpool_solution : wishpool_target_prop := by
  intro n hn W lo hi hpos hlo hspec A B
  have hspecUpstream : WeightedBotcherWenzel.SpectralExtrema W lo hi := hspec
  have hweighted : WeightedBotcherWenzel.weightedSq A W =
      WeightedBottcherWenzelII.weightedFrobeniusSq A W := rfl
  have hfrob : RHLinalg.frobSq B = WeightedBottcherWenzelII.frobeniusSq B := by
    calc
      RHLinalg.frobSq B = WeightedBotcherWenzel.weightedSq B 1 :=
        (WeightedBotcherWenzel.weighted_one B).symm
      _ = WeightedBottcherWenzelII.frobeniusSq B := by
        simp only [WeightedBotcherWenzel.weightedSq, WeightedBottcherWenzelII.frobeniusSq,
          Matrix.mul_one]
  have hcomm : WeightedBotcherWenzel.weightedSq (commutator A B) W =
      WeightedBottcherWenzelII.weightedFrobeniusSq (A * B - B * A) W := by
    first
    | rfl
    | have hsign : commutator A B = -(A * B - B * A) := by
        unfold commutator
        abel
      simp only [hsign, WeightedBotcherWenzel.weightedSq,
        WeightedBottcherWenzelII.weightedFrobeniusSq, Matrix.conjTranspose_neg, neg_mul_neg]
  rw [← hcomm, ← hweighted, ← hfrob]
  have upstream := WeightedBotcherWenzel.result
  unfold WeightedBotcherWenzel.claim at upstream
  exact upstream n hn W lo hi hpos hlo hspecUpstream A B
