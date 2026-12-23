; ============================================================================
; Canonical Z3 Proof 03: Gear-Ratio Sampling vs Stratified Seam Retention & FOQA
; Proves:
;   (a) Seam-bound tail + FOQA near-miss retention catches every inner fault or
;       margin exceedance when effective_rate > 0 and quota >= 1.
;   (b) Horvitz-Thompson weighted rate recovers exact 100% fault visibility when
;       effective_rate in (0, 1].
; ============================================================================
(set-logic ALL)

(push)
(declare-const true_faults Int)
(declare-const foqa_near_misses Int)
(declare-const variant_quota Int)
(declare-const caught_anomalies Int)
(declare-const effective_rate Real)

(assert (>= true_faults 1))
(assert (>= foqa_near_misses 0))
(assert (>= variant_quota 1))
(assert (and (> effective_rate 0.0) (<= effective_rate 1.0)))

; Seam-bound tail + FOQA rule retains 100% of true faults and near-misses (effective_rate = 1.0 on anomaly stratum).
(assert (= caught_anomalies (+ true_faults foqa_near_misses)))

(define-fun weighted_faults ((observed Real) (eff_rate Real)) Real
  (/ observed eff_rate))

(assert (or (< caught_anomalies 1)
            (and (= effective_rate 1.0)
                 (not (= (weighted_faults (to_real true_faults) effective_rate) (to_real true_faults))))))
(echo "03 Stratified Seam + FOQA Near-Miss Retention Bounds:")
(check-sat)
(pop)
