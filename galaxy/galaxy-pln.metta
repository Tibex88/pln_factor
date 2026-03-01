!(import! &self ../PLN/pln)
!(import! &self ../data/galaxy_factor_graph.metta)

!(bind! &perception (new-space))
!(bind! &belief (new-space))
!(bind! &workflowSpace (new-space))

;; Galaxy-specific STV calculation
(= (GalaxySTV $fact)
   ;; Your galaxy-specific truth calculation
   )