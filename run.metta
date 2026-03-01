
; !(import! &self galaxy_factor_graph)
!(import! &self pln)

; Load the galaxy integration helpers (will use the same &self where the graph atoms live)
; !(load "galaxy/galaxy_pln.metta")

; Populate &belief from the already-imported factor graph and run a basic PLN query
!(populate-beliefs)
!(log "Belief size (after populate from run.metta):" (length (collapse (match &belief (Inheritance $A $B $T) (Inheritance $A $B $T)))))
!(run-pln-query)
(= (PLN.Config.MaxSteps) 500)
; Minimal runner: collect all UserQuery inheritance atoms into a KB,
; log a small sample and the size, then run PLN.Query to see PLN's output.
!(log "Collected KB (first 5 atoms):" (slice (collapse (match &self (Inheritance UserQuery $Tool $STV) (Inheritance UserQuery $Tool $STV))) 0 5))
!(log "KB size (tuple):" (length (collapse (match &self (Inheritance UserQuery $Tool $STV) (Inheritance UserQuery $Tool $STV)))))
!(PLN.Query (collapse (match &self (Inheritance UserQuery $Tool $STV) (Inheritance UserQuery $Tool $STV))) (Inheritance UserQuery $Tool $STV))

; Try deriving new beliefs using PLN.Derive with a simple task (ask PLN to search for UserQuery links)
!(log "Running PLN.Derive (this may take a moment)")
!(log "PLN.Derive result (first 10):" (slice (PLN.Derive ((Inheritance UserQuery $W (stv 0.5 0.5))) (collapse (match &self (Inheritance $A $B $T) (Inheritance $A $B $T)))) 0 10))
!(log "PLN.Derive size:" (length (PLN.Derive ((Inheritance UserQuery $W (stv 0.5 0.5))) (collapse (match &self (Inheritance $A $B $T) (Inheritance $A $B $T))))))
!(PLN.Query (PLN.Derive ((Inheritance UserQuery $W (stv 0.5 0.5))) (collapse (match &self (Inheritance $A $B $T) (Inheritance $A $B $T)))) (Inheritance UserQuery $Tool $STV))
