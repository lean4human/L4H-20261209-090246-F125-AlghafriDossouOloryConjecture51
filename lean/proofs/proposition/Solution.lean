-- trureturing-ref: 837f9c718ae0607cf45876459311ba4677717d22
import Target
import D5.S3.Combinatorics.Graph.MarkedConnected.Conjecture51

theorem wishpool_solution : wishpool_target_prop := by
  intro V _ B S horder hB hdel hS
  exact MarkedConnected.conjecture51 B S horder hB hdel hS
