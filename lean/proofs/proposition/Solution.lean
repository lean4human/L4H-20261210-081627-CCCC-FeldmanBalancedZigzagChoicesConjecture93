-- trureturing-ref: 1161e97e2525bf5f234321685d4420c8c52f30a4
import Target
import D5.S3.Combinatorics.Zigzag.FeldmanConjectureNineThree

private theorem feldmanZigzagCount_eq (t : Nat) :
    feldmanZigzagCount t = D5.S3.Combinatorics.Zigzag.balancedCount t := by
  with_unfolding_all
    rfl

theorem wishpool_solution : wishpool_target_prop := by
  unfold wishpool_target_prop
  simpa only [feldmanZigzagCount_eq] using
    D5.S3.Combinatorics.Zigzag.feldman_conjecture_nine_three
