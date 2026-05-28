(local lpeg (require :lpeg))
(local view (require :fennel.view))
(local lume (require :lume))

(local file   (require :pl.file))
(local str (require :pl.stringx))
(local OrderedMap (require :pl.OrderedMap))

(local p-stars   (lpeg.C (^ (lpeg.P "*") 1)))
(local p-space   (lpeg.P " "))
(local p-newline (lpeg.P "\n"))
(local p-title   (lpeg.C (^ (- (lpeg.P 1) p-newline) 1)))
(local p-heading (lpeg.Ct (* p-stars p-space p-title p-newline)))
(local p-body  (lpeg.C (^ (- (lpeg.P 1) (lpeg.P (* p-newline (lpeg.P "*")))) 1)))
(local org
       (lpeg.P
        {1        :node
         :node     (lpeg.Ct
                    (* (lpeg.V :heading)(lpeg.V :body)))
         :heading p-heading
         :body    p-body}))

(let [txt           (file.read "/home/cyan/roam/lpeg-parsing.org")
      lines         (str.splitlines txt)
      txt-selection (table.concat lines "\n" 7 14)
      parser (org:match txt-selection)
      result (OrderedMap)]
  (result:set :level   (length (. (. parser 1) 1)))
  (result:set :heading (. (. parser 1) 2))
  (result:set :body (. parser 2))
  (print (result:__tostring))
  txt-selection)



