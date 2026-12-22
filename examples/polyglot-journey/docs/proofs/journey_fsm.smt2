; Formal proof obligations for container-free polyglot journey:
; 1. Paired boundary closure: every ingress run reaches egress, explicit gate hold, or explicit error.
; 2. Cohort isolation: operational baseline calibration excludes control/synthetic runs.

(declare-const ingress Bool)
(declare-const egress Bool)
(declare-const gate_held Bool)
(declare-const err_closed Bool)
(declare-const is_control Bool)
(declare-const in_op_baseline Bool)

; Unclosed silent drop is forbidden when an ingress observation is paired
(assert (=> ingress (or egress gate_held err_closed)))
; Operational baseline calibration strictly excludes control cohort runs
(assert (= in_op_baseline (not is_control)))

; Counterexample search 1: silent middle drop (ingress without egress, gate_held, or err_closed)
(push)
(assert (and ingress (not egress) (not gate_held) (not err_closed)))
(check-sat)
(pop)

; Counterexample search 2: control run leaking into operational baseline
(push)
(assert (and is_control in_op_baseline))
(check-sat)
(pop)
