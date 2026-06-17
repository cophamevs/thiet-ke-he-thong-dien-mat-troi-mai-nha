;; PV Helper — AutoLISP utilities for solar PV design
;; Load via AutoCAD MCP: system(operation="execute_lisp", data={code: "(load \"pv-helper.lsp\")"})

;; Calculate module array dimensions
(defun c:pv-array ( / mw mh gap cols rows total-w total-h )
  (setq mw (getreal "\nModule width (mm): "))
  (setq mh (getreal "\nModule height (mm): "))
  (setq gap (getreal "\nGap between modules (mm): "))
  (setq cols (getint "\nNumber of columns: "))
  (setq rows (getint "\nNumber of rows: "))
  (setq total-w (+ (* mw cols) (* gap (1- cols))))
  (setq total-h (+ (* mh rows) (* gap (1- rows))))
  (princ (strcat "\nArray size: " (rtos total-w 2 0) " x " (rtos total-h 2 0) " mm"))
  (princ)
)

;; Batch insert modules in grid
(defun c:pv-grid ( / block cols rows gap base-x base-y x y i j )
  (setq block (getstring "\nBlock name: "))
  (setq cols (getint "\nColumns: "))
  (setq rows (getint "\nRows: "))
  (setq gap (getreal "\nGap (mm): "))
  (setq base-x (getreal "\nBase X: "))
  (setq base-y (getreal "\nBase Y: "))
  (setq i 0)
  (repeat rows
    (setq j 0)
    (repeat cols
      (setq x (+ base-x (* j (+ 1134 gap)))) ; module width + gap
      (setq y (+ base-y (* i (+ 1722 gap)))) ; module height + gap
      (command "_.-insert" block (strcat (rtos x 2 0) "," (rtos y 2 0)) 1 1 0)
      (setq j (1+ j))
    )
    (setq i (1+ i))
  )
  (princ)
)

(princ "\nPV Helper loaded. Commands: PV-ARRAY, PV-GRID")
(princ)
