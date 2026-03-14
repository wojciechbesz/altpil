(load "u.l")
(load "er.l")
(pool "my.db")
(reqses)

(setq *JS NIL)

(de usr (Email Pass)
 (let? Usr (db '.em '+Usr Email)
   (when (= (get Usr '.pas) Pass) Usr)))

(when *NextUrl (saveToSes "WantedUrl" @ T))

(de redirToWantedUrlOrRoot ()
  (redirect (or (cutFromSes "WantedUrl" T) "/")))

(de edit ()
 (html 0 '("/m.css")
  (let (PPE "Please enter an email."
        PPP "Please enter a password.")
   (<div> "flexc- h100vh- bggra2-"
    (<post> NIL NIL
     (<div> "bgwhi- p5- br3-"
      (letev '*Email
       (t "label" NIL "Email"
        (let *Style (c "b2- br- block- w100%-" (if E "bred6-" "bbla-")) (<field> NIL V)))
       (when E
        (<p> "cred6- Fcb_"
         (cond ((= "emp" E) (prin PPE))
          ((= "emailNotInDb" E) (prin "Wrong email."))))))
      (letev '*Password
       (t "label" NIL "Password"
        (<inp> (l  (c "b2- br- block- w100%-" (if E "bred6-" "bbla-"))
                (name_ "*Password") (type_ "password") (value (val V))))
        (when E
         (<p> "cred6- Fcb_"
          (cond ((= "emp" E) (prin PPP))
           ((= "wrongPass" E) (prin "Wrong password.")))))))
      (t "input" (l "bgred4- br4- w100%- mt2- py1-"
                  (name_ "*ESubmit") (type_ "submit") (value "Sign in")))
      (<but> "bgred4- br4- w100%- mt2- py1-" "New to Altnet? Sign up")
      (<an> (l "cred7- mt2- block-" (href (mkap *U_PASSREMIND))) "Forgot password?")))))))

(de passRemind ()
 (html 0 '("/m.css")
  (let (PPE "Please enter an email.")
   (<div> (l "flexc- h100vh- bggra2-" (hxboost))
    (<post> NIL NIL
     (<div> "bgwhi- p5- br3-"
      (<p> NIL "Enter your email and we will send you the password.")
      (letev '*EmForPr
       (let *Style (c "b2- br- block- w100%-" (if E "bred6-" "bbla-")) (<field> NIL V))
       (when E
        (<p> "cred6- Fcb_"
         (cond ((= "emp" E) (prin PPE))
          ((= "emailNotInDb" E) (prin "Wrong email."))))))
      (t "input" (l "bgred4- br4- w100%- mt2- py1-"
                  (name_ "*ESubmit") (type_ "submit") (value "Send")))))))))
(cond
 ((= *U_LOGIN *Url)
  (when *Post
   (cond
    ((= *ESubmit "Sign in")
     (cond
       ((sp? *Email) (with '*EdErr (set (:: *Email) "emp")))
       ((not (db '.em '+Usr *Email)) (with '*EdErr (set (:: *Email) "emailNotInDb"))))
     (cond
      ((sp? *Password) (with '*EdErr (set (:: *Password) "emp")))
      ((not (usr *Email *Password)) (with '*EdErr (set (:: *Password) "wrongPass"))))
     (when (not (getl '*EdErr))
      (let? Usr (usr *Email *Password)
       (curSesLogin Usr)
       (redirToWantedUrlOrRoot)
      )))))
  (edit))
 ((= *U_LOGOUT *Url)
  (sesLogout *Session)
  (redirToWantedUrlOrRoot))
 ((= *U_PASSREMIND *Url)
  (when *Post
   (cond
    ((sp? *EmForPr) (with '*EdErr (set (:: *EmForPr) "emp")))
    ((not (db '.em '+Usr *EmForPr)) (with '*EdErr (set (:: *EmForPr) "emailNotInDb"))))
   (when (not (getl '*EdErr))
    (html 0 '("/m.css")
     (<div> "flexc- h100vh- bggra2-"
       (<post> NIL NIL
        (<div> "bgwhi- p5- br3-"
         (<p> NIL "Check your email, we have sent you the password then " (<an>
         (l "cred7- mt2- fwbolder-" (href (mkap *U_LOGIN))) "log in") "
         again.")))))))
  (passRemind)))

