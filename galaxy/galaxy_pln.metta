; Load necessary files by path so this script can be run directly
!(load "../pln.metta")
!(load "../data/galaxy_factor_graph.metta")

; Bind simple spaces for perception and beliefs
!(bind! &perception (new-space))
!(bind! &belief (new-space))

; Increase inference steps if you want more derivations
(= (PLN.Config.MaxSteps) 200)

; Populate &belief from the exported factor graph atoms
(= (populate-beliefs)
   (let $ignored (match &self (Inheritance $A $B $T) (add-atom &belief (Inheritance $A $B $T))))
   (collapse (match &belief (Inheritance $A $B $T) (Inheritance $A $B $T))))


; Run a PLN query over the belief space for Inheritance atoms
(= (run-pln-query)
   (PLN.Query (collapse (match &belief (Inheritance $A $B $T) (Inheritance $A $B $T))) (Inheritance $A $B $T)))

; Convenience: derive new beliefs from a simple task (UserQuery pattern)
(= (derive-userquery-beliefs)
   (let $tasks ((Inheritance UserQuery $W (stv 0.5 0.5)))
        (PLN.Derive $tasks (collapse (match &belief (Inheritance $A $B $T) (Inheritance $A $B $T))))))

; Auto-run population and a basic query when this file is executed
!(populate-beliefs)
!(log "Belief size after populate:" (length (collapse (match &belief (Inheritance $A $B $T) (Inheritance $A $B $T)))))
!(run-pln-query)

; End of galaxy_pln.metta
