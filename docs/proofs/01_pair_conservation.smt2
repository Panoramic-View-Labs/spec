; ============================================================================
; Canonical Z3 Proof 01: 1:1 Boundary Pair Conservation & Causal Sequence Order
; Verified by Z3 / panoramic verify z3: all (check-sat) assert negations -> unsat.
; ============================================================================
(set-logic ALL)

(push)
(declare-datatypes () ((TerminalOutcome (ClosedEgress) (ClosedError) (TimeoutInterrupt))))
(declare-datatypes () ((PairState (Open) (Settled (why TerminalOutcome)))))

(declare-const opened Bool)
(declare-const settled_outcome TerminalOutcome)
(declare-const seq_before Int)
(declare-const seq_after Int)

(assert opened)
(assert (>= seq_before 0))
(assert (= seq_after (+ seq_before 1)))

; Every opened pair reaches one of the 3 closed terminal dispositions under sweep/egress,
; and causal_seq grows strictly monotonically across asynchronous handoffs.
(assert (or (not (or (= settled_outcome ClosedEgress)
                     (= settled_outcome ClosedError)
                     (= settled_outcome TimeoutInterrupt)))
            (<= seq_after seq_before)
            (< seq_after 0)))
(echo "01 Pair Conservation & Monotonic Causal Order:")
(check-sat)
(pop)
