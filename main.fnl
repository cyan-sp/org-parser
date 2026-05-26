(local lpeg (require :lpeg))
(local view (require :fennel.view))
(local lume (require :lume))

(local file   (require :pl.file))

(local stars (lpeg.C (^ (lpeg.P "*") 1)))
(local space (lpeg.P " "))
(local new-line      (lpeg.P "\n"))
(local title   (lpeg.C (^ (- (lpeg.P 1) new-line) 1)))
(local heading (lpeg.Ct (* stars space title new-line)))

(let [txt           (file.read "/home/cyan/roam/lpeg-parsing.org")
      lines         (str.splitlines txt)
      txt-selection (table.concat lines "\n" 7 13)]
  ;; txt-selection
  (heading:match txt-selection)
  )


