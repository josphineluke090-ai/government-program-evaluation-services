(define-data-var admin principal tx-sender)

(define-map program-records
  { program-id: uint }
  {
    name: (string-ascii 256),
    start-year: uint,
    budget: uint,
    participants: uint,
    outcome-score: uint,
    impact-rating: (string-ascii 50)
  })

(define-map evaluations
  { program-id: uint, evaluator: principal }
  {
    effectiveness: uint,
    cost-per-outcome: uint,
    recommendation: (string-ascii 200),
    evaluation-date: uint
  })

(define-map improvement-actions
  { action-id: uint }
  {
    program-id: uint,
    action-description: (string-ascii 300),
    priority-level: uint,
    implementation-status: (string-ascii 50)
  })

(define-data-var next-program-id uint u0)
(define-data-var next-action-id uint u0)

(define-public (register-program (name (string-ascii 256)) (budget uint) (participants uint))
  (let ((program-id (var-get next-program-id)))
    (begin
      (map-set program-records
        { program-id: program-id }
        {
          name: name,
          start-year: (+ u0 u0),
          budget: budget,
          participants: participants,
          outcome-score: u0,
          impact-rating: "PENDING"
        })
      (var-set next-program-id (+ program-id u1))
      (ok program-id))))

(define-public (submit-evaluation (program-id uint) (effectiveness uint) (cost-per-outcome uint) (recommendation (string-ascii 200)))
  (let ((evaluator tx-sender))
    (begin
      (asserts! (<= effectiveness u100) (err u101))
      (asserts! (is-some (map-get? program-records { program-id: program-id })) (err u102))
      (map-set evaluations
        { program-id: program-id, evaluator: evaluator }
        {
          effectiveness: effectiveness,
          cost-per-outcome: cost-per-outcome,
          recommendation: recommendation,
          evaluation-date: u0
        })
      (ok true))))

(define-public (update-impact-rating (program-id uint) (rating (string-ascii 50)) (outcome-score uint))
  (begin
    (asserts! (is-eq tx-sender (var-get admin)) (err u103))
    (match (map-get? program-records { program-id: program-id })
      record (begin
        (map-set program-records
          { program-id: program-id }
          (merge record { impact-rating: rating, outcome-score: outcome-score }))
        (ok true))
      (err u104))))

(define-public (record-improvement-action (program-id uint) (action (string-ascii 300)) (priority uint))
  (let ((action-id (var-get next-action-id)))
    (begin
      (asserts! (is-eq tx-sender (var-get admin)) (err u103))
      (asserts! (is-some (map-get? program-records { program-id: program-id })) (err u102))
      (asserts! (<= priority u5) (err u105))
      (map-set improvement-actions
        { action-id: action-id }
        {
          program-id: program-id,
          action-description: action,
          priority-level: priority,
          implementation-status: "PENDING"
        })
      (var-set next-action-id (+ action-id u1))
      (ok action-id))))

(define-read-only (get-program (program-id uint))
  (map-get? program-records { program-id: program-id }))

(define-read-only (get-evaluation (program-id uint) (evaluator principal))
  (map-get? evaluations { program-id: program-id, evaluator: evaluator }))

(define-read-only (get-improvement-action (action-id uint))
  (map-get? improvement-actions { action-id: action-id }))

