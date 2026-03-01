!(import! &self pln)
!(import! &self galaxy_factor_graph)

;; ---------------------------------------------
;; Galaxy PLN Recommendation Snippet
;; ---------------------------------------------

;; --- Utility functions ---
;; Return highest-confidence tool from a list of candidate atoms
(= (BestTool $Candidates)
   (BestCandidate ConfidenceRank () $Candidates))
