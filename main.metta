!(import! &self galaxy/galaxy_pln)
!(import! &self galaxy/workflow_reasoning)

;; Main reasoning function
(= (recommend-workflow $query)
   (collapse (|- (UserQuery $query) (RecommendedWorkflow $w))))