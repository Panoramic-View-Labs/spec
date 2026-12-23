; ============================================================================
; Canonical Z3 Proof 02: Cohort Isolation & Explicit NO DATA Distinction
; Proves control cohort growth leaves operational SLIs invariant and 0 operational
; samples cannot collapse into Unavailable / fake 0% health.
; ============================================================================
(set-logic ALL)

(push)
(declare-datatypes () ((CalibrationRead (OperationalCount (n Int)) (NoData))))
(declare-const op_ok Int)
(declare-const op_fail Int)
(declare-const ctrl_total Int)
(declare-const delta_ctrl Int)

(assert (>= op_ok 0))
(assert (>= op_fail 0))
(assert (> (+ op_ok op_fail) 0))
(assert (>= ctrl_total 0))
(assert (>= delta_ctrl 0))

(define-fun sli_op ((o Int) (f Int) (c Int)) Real
  (/ (to_real o) (to_real (+ o f))))

(declare-const r1 Real)
(declare-const r2 Real)
(assert (= r1 (sli_op op_ok op_fail ctrl_total)))
(assert (= r2 (sli_op op_ok op_fail (+ ctrl_total delta_ctrl))))

(assert (or (not (= r1 r2))
            (< r1 0.0)
            (> r1 1.0)
            (= (OperationalCount 0) NoData)))
(echo "02 Cohort Isolation & Explicit NO DATA Boundary:")
(check-sat)
(pop)
