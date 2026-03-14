# custom server code
# modify then restart server using runme script

# TODO: transient vars are in this function, danger!, I think best thing to do
# is to move this function to http.l
(de _htSet (L Val)
  # (tty (prin "_htSet ") (printsp L) (println Val))
  (let "Var" (intern (ht:Pack (car (setq L (split L ":"))) T))
    (cond
      ((and *Allow (not (idx *Allow "Var")))
        # (tty (println "first "))
        (notAllowed "Var")
        (throw 'http) )
      ((cadr L)
        # (tty (println "second "))
        (let? N (format (car (setq L (split @ "."))))
          (case (caadr L)
            ("x" (setq Val (cons (format Val))))
            ("y" (setq Val (cons NIL (format Val)))) )
          (nond
            ((memq "Var" "*HtSet")
              (push '"*HtSet" "Var")
              (set "Var" (cons (cons N Val)))
              Val )
            ((assoc N (val "Var"))
              (queue "Var" (cons N Val))
              Val )
            (NIL
              (let X @
                (cond
                  ((nand (cadr L) (cdr X)) (con X Val))
                  ((car Val) (set (cdr X) @))
                  (T (con (cdr X) (cdr Val))) ) ) ) ) ) )
      (T 
        (if (= "*" (caar L))
          # (set "Var" Val)
          # If var has multiple values then create list. A little tricky, coz
          # our var is in value of "Var", so we want "Var" unquoted when just
          # referring to our var, and we want (val "Var") when we refer to
          # contents of our var. And also, initially value of transient string
          # is transient string itself, so it's kind of equivalent of transient
          # string being NIL
          (cond
            ((= "Var" (val "Var")) (set "Var" Val))
            ((and (<> "Var" (val "Var")) (atom (val "Var")))
              (set "Var" (append (list (val "Var")) (list Val))))
            ((pair (val "Var")) (set "Var" (append (val "Var") (list Val)) ))  )
          (put "Var" 'http Val) ) ) ) ) )

(patch http '(if (<> *ConId *SesId) @S)
  '(if (<> *ConId *SesId)
    (prog (task (close *HtSock)) (off *HtSock))
    (setq
      L (split (setq *Uri U) "?")
      U (car L)
      L (mapcan
        '((A)
          (cond
            ((cdr (setq A (split A "=")))
              (nil (_htSet (car A) (htArg (cadr A)))) )
            ((tail '`(chop ".html") (car A))
              (cons (pack (car A))) )
            (T (cons (htArg (car A)))) ) )
        (split (cadr L) "&") ) )
    (unless (setq *Url (ht:Pack U T))
      (setq  *Url (car *Home)  U (cdr *Home)) )
    (out *HtSock
      (cond
        ((match '("-" @X "." "h" "t" "m" "l") U)
          (and *SesId (timeout *Timeout))
          (apply try L 'html> (extern (ht:Pack @X T))) )
        ((disallowed)
          (notAllowed *Url)
          (http404) )
        ((= "!" (car U))
          (and *SesId (timeout *Timeout))
          (apply (val (intern (ht:Pack (cdr U) T))) L) )
        ((tail '("." "l") U)
          (and *SesId (timeout *Timeout))
          (apply script L *Url) )
        ((match (append (chop *U_SOFT) '("/" @X)) U) (script "thing.l" @X))
        ((= (chop *U_NEWAPP) U) (script "thing.l"))
        ((= (chop *U_SEARCH) U) (script "thing.l"))
        ((= (chop *U_IMGADD) U) (script "imgadd.l"))
        ((= (chop *U_IMGUPORD) U) (script "imgupdateorder.l"))
        ((= (chop *U_IMGDEL) U) (script "imgdel.l"))
        ((= (chop *U_LOGOADD) U) (script "logoadd.l"))
        ((= (chop *U_LOGIN) U) (script "login.l"))
        ((= (chop *U_LOGOUT) U) (script "login.l"))
        ((= (chop *U_PASSREMIND) U) (script "login.l"))
        ((= '("d" "e" "b" "u" "g") U) (script "debug.l"))
        ((=  U NIL) (script "land.l"))
        ((=T (car (info *Url)))
          (if (info (setq *Url (pack *Url "/default")))
            (apply script L *Url)
            (http404) ) )
        ((assoc (stem U ".") *Mimes)
          (apply httpEcho (cdr @) *Url) )
        (T (httpEcho *Url "application/octet-stream" 1 T)) ) ) ) )

(lintfile)
