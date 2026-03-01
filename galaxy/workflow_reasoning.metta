;; Workflow recommendation rules
(= (|- (UserNeeds $domain) (RecommendedWorkflow $w))
   (Inheritance $w (Domain $domain)))

;; Tool inference rules
(= (|- (Workflow $w) (UsesTool $t))
   (Inheritance $w (ToolRequirement $t)))