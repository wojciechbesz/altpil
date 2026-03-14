(load "u.l")
(load "er.l")
(pool "my.db")
(reqses)
(setq *JS NIL)

(de validThing? (A)
  (when (fully '((X)(or (alnu X)(= X "-"))) A) A))

(cond
  ((= *U_SEARCH *Url)
    (setq *Page (or (> (get 'p 'http) 0) 1))
    (setq *Query (validThing? (get 'q 'http))))
  ((= *U_NEWAPP *Url) (on *Create))
  ((pre? (pack *U_SOFT "/") *Url)
    (prog
      (setq *N (next))
      (when (suf? (mkap *U_EDIT) *N)
        (prog (on *Edit) (setq *N (head (- (length (mkap *U_EDIT))) *N))))
      (setq *Thing (db '.nm '+Th (pack *N)))
      (cond
        ((= "ac" (get 'tab 'http)) (setq *Tab "actab"))
        ((= "c" (get 'tab 'http)) (setq *Tab "ctab"))
        (T (setq *Tab "altab"))))))

# (o *Home *Host *Port *Post *Uri *Url *Referer
#     *Cookies *Top *JS *Allow *HtSet *Query *Thing *Page *Dn *Blurb
#     *Pricing *Pl *Twitter *Facebook *GameSeries *Edit *Create *ESubmit
#     *ImgDirTmp)

# (tty (prin "All globals: ") (println (what "*@")))

# blurb or part of description
(de blurb (B D)
  (or B (when D (pack (head 100 (chop D)) "..."))))

# platform item
# Ti title, S subscript, DM dark mode
(de plaItem (Ti S DM)
  (<li> (c "px2- py1- mr1- mb1- br1- Fcb_ ib-"
      (if DM "bgtea9- cgra4-" "bggra1- cgra7- b- bgra3-"))
    (prin (if S (pack Ti " ") Ti))
    (when S (<span> "fsxs-" S))))

(de likBox (O G C)
 (with O
  (let N (pack "LikBox" (: .nr) "_")
   (<div> (c "LikBox_ w12- md:w16- floatl- lgg:abs- lgg:r102- mr4- mb2-" C N)
    (let Logo (mkp *IMGDIR (: .nm) "logo.png")
     (if (info Logo)
      # append some bullshit to img so browser refreshes it after my js has
      # modified it using ajax (do I need logo refresh here?)
      # (<div> "bgwhi- p1- mb2-" (<img> (pack "/" Logo "?" (usec)) (: .nm)))
      (<div> "bgwhi- p1- mb2-" (<img> (pack "/" Logo ) (: .nm)))
      (<div> "w12- h16- mb2- md:w16- outdotted- outgra4-")))
    (<div> (l (c "Likes_ br1- tacenter- Fcb_ cbla-"
               (if G "bggra2- b- bgra2-" "bgwhi-"))  )
     (<div> (l "NumLikes_" (cons "thing" (: .nm))) (prin (or (length (: .li2)) 0))))
    (<div> (l (c "fillc-" (if G "cgra2-" "cwhi-")) (ah)) (downArIcon) )
    (let (Lik (likes? (loggedUser) O) Tex (if Lik "Unlike" "Like" ))
     (<but> (l "flex- jcc- bggre7- p1- fssm- br1- cwhi- h:bgbla- f:bgbla- w100%-"
             (al Tex) (hxpost (mkap *U_SOFT (: .nm) *U_LIKE))
             '("hx-swap" . "outerHTML") (hxencm)
             (hxvals
              (l (cons (if Lik '*Unlike '*Like) T) (cons '*likBoxO O)
               (cons '*likBoxG G) (cons '*likBoxC C)))
             (hxtg (pack "." N)) (hxsel (pack "." N))
            )
      (<div> "HeartIcon_ w5- h5- hid- md:block-")
      (<div> "ib- ml1- Fcb_" Tex)))))))
# (trace 'likBox)

(de thingDesc (O N)
  (<section> "ThDes_ bgtea8- pt10-"
    (<h1> "sr- bgwhi-" "Description")
    (<div> *Wam
      (<div> "flex- jcsb-" # top row
        (<div> "TBP_ md:w3/5- lgg:rel- cwhi- flexauto-" # Title Blurb Platforms
          (likBox O NIL)
          (<p> "fs3xl- Fcb_" (<tl> N (get O '.dn))) # title
          (<div> "md:fslg- mb1-" # blurb
            (ht:Prin (blurb (get O '.blu) (get O '.des))))
          (<ul> NIL
            (for I (mapcar '((X) (cap (get X '.nm))) (get O '.pla)) (plaItem I NIL T))))
        (<div> "flex- jce- md:w2/5-" # cog
          (<div> "Cog_ rel-"
            (<but> '("bgtea9- h:bgtea5- f:bgtea5- w9- h10- br1- p1-" (id_ "cog")
                (ac "Cogmenu")) (<div> "CogIcon_ h100%-"))
            (<ul> (l (id_ "Cogmenu") "hid- abs- right0- top0- mt10- bggra1- w14rem-
                br1- z50-" (role "menu") (alb "cog"))
              (let Li
                '((H C DM ATT)
                  (<li> (c "h:bggra3- brt1- h:cgra9-" (if DM "cgra4-" "cgra7-"))
                    (<an> (l "py2- px5- flex-" (href H) (role "menuitem")
                        (ti "-1") ATT) C)))
                (Li (mkap *U_SOFT (get O '.nm) *U_EDIT)
                 "Edit infomation" NIL)
                (Li "#" "Suggest alternative" T)
                (Li "#" "Report a problem" T))))))
      (<div> "DesAndThum_ mt4- md:mb16- mdd:flex- mdd:jcsb-"
        (<div> "mt2- md:mt0- cgra4- mdd:w3/5-"
          (<div> NIL (prin (get O '.des)))
          (<ul> "ThMoInf_ cgra5- mt8- spacey3- hid-"
            (let (CN (cap N)
                HC "cwhi- Fcb_"
                PC "cgra2-")
              (<li> NIL
                (<h3> HC (prin CN " is listed in"))
                (<p> PC
                  (for (L '(("Oh My List" "/link1")
                        ("Debian Elementary XFCE: Best Apps for a balanced system" "/link2")
                        ("The Lightweight Champions (GNU/Linux Distros)" "link3")
                        ("Software I use on GNU/Linux" "link4")) L (cdr L))
                    (<href> (pack (caar L) (if (cdr L) ", " ".")) (cdar L)))))
              (<li> NIL 
                (<h3> HC (prin "Apps for " CN))
                (<p> PC
                  (prin CN " is also a platform with ")
                  (<href> "181 apps" "linkx") " listed on AlternativeTo."))
              (<li> NIL (<h3> HC (<tl> N CN) " website"))
              (<li> NIL (<h3> HC "Features")
                (let *Style PC ( <href> "Extensible by Plugins/Extensions" "linkx")))
              (<li> NIL 
                (<h3> HC "Category")))))
        (<div> (c "Thumbs_ mt10- grid- gap3- grid2sm- smm:grid2md-"
            "sm:grid4md- jcc- mdd:w2/5- mdd:grid2sm- acfs-"
            "mdd:mt0- mdd:jce- lg:grid3sm- lg:ml16-")
          (let (C "w24- h24- smm:w32- smm:h32- mdd:w24- mdd:h24-"
              Dir (imgDir (get O '.nm))
              Imgs (imgOrder Dir))
           (for i Imgs
            (let (Full (mkp "/" Dir i) # for browser, need absolute URL so prepend slash!
                  Thumb (pack Full "_thumb.png"))
             (<an> (l (c "Thumb_ bgwhi- p1- br1- G_ ofh-" C)
                    (href Full)
                    (ds "jslghtbx" Full)
                    '(data-jslghtbx-group . "g1"))
              (let *Style "w100%- hauto- grayed- h:thumbs- Gfthumbs_"
               (<img> Thumb (pack "Thumbnail of " N))))))
            (let R '(<an> (l (c "AddThumb_ bgwhi- br1- cgra2- h:cgra4-"
                    "f:cgra4- fillc- p1- maxw100%- flexc-" C)
                  (href (mkap *U_SOFT N *U_EDIT))
                  (al "Add image"))
                (<div> "w1/2- h1/2-" (plusIcon (ah))))
              (cond
                ((= (length Imgs) 0) (eval R) (eval R) (eval R))
                ((= (length Imgs) 1) (eval R) (eval R))
                ((< (length Imgs) 12) (eval R)))))))
      (<div> "ThirdRow_ md:flex- fdrr- jcsb- mt4- md:mt0-"
        (<div> "flex- flexw- jcc- aic-"
         (<but> (l (c "cwhi- Fcb_ h12- md:w32- brsm- w100%-"
                    "bggre7- h:bgbla- f:bgbla-")
                 (id_ "maiBut") (ds "a" *MAINF) (ds "b" *LAINF)) *MAINF)
          (<an> (l (id_ "websiteBut") (href "https://gnu.org")
              "cwhi- ml2- tdu- mt2- md:mt0-") "Website"))
        (<div> (l "AlComRev_ flex- mt4- md:mt0- Fcb_ fssm- md:fsbase-"
            (role "tablist"))
          (let B '((Ti Nu A AS?)
              (<but> (l "bgtea9- cwhi- h:bgtea5- brsm- p4- ml1-"
                  (type_ "button") (role "tab")
                  (cons 'id Ti) (ac A) (when AS? (ast)))
                (prin (pack (cap Ti) " ")) (<span> "op75-" "·") " "
                (<span> "op75-" Nu)))
            (B "alternatives" (length (collect '.thi '+Al O)) "altab" (= *Tab "altab" ))
            (B "comments" 0 "ctab" (= *Tab "ctab" ))
            (B "activity" (length (collect '.thi '+Ac O))
              "actab" (= *Tab "actab" )))))))
  )

# L list of alts or things, A true if L is list of alts
# LAt link attributes
(de alts (L A LAt)
  (if L
    (for E L
      (with E
        (<article> "flex- aifs- mt4- rel-"
          (<div> "flexg1- G_"
            (<h2> "AlTitle_ Fcb_ fs2xl-"
              (<tl> (if A (: .al .nm) (: .nm)) (if A (: .al .dn) (: .dn))
              "GreLnk_" LAt )
              (if A (<span> "vish- Ghvisv_ cgra6- fssm- ml2- if-"
                  "Good alternative?"
                  (let C "flex- mx1- Fcb_ f:outn-"
                    (<but> (c "cgre6- h:cgre9-" C) "YES")
                    (<but> (c "cred6- h:cred9-" C) "NO")))
                (<span> "cgra7- fssm- ml2-"
                  (prin (pack (length (collect '.thi
                          '+Al E)) " alternatives")))))
            (<div> "Alt1Des_ cgra7- fsbase-"
              (ht:Prin (blurb (if A (: .al .blu) (: .blu))
                  (if A (: .al .des) (: .des))))
              (when A
                (for Op (collect '.al '+Opi E E '.tex)
                  (<div> "flex- p3- my2- bggra1- br1- fssm- b- bgra3-"
                    (<div> "w8- h8- flexs0-"
                      (<div> "bgtea5- brmax- h100%- p1.5-"
                        (<div> "ThumbUpIco_ h100%-")))
                    (<div> "ml4-" (ht:Prin (chop Op)))))))
            (<ul> "AlPlats_ mt4- mb16-"
              (for P (mapcar '((X) (get X '.nm)) (get (if A (: .al) E) '.pla))
                (plaItem (cap P) NIL NIL))))
          (likBox (if A (: .al) E) T "flexg0- flexs0- ml4-"))))
    (if A (message
        "No alternatives found"
        "There are no alternatives in the database. Feel free to  add any
        alternative that you know of, or ask your friends on or Facebook if they
        can help out.")
      (message "No application has been found :-(")
        )))

# O thing object, G gray mode
(de _read (O G)
  (when O
    (let (N (get O '.nm))
      (<div> "DesAndAlts_"
        (thingDesc O N)
        (<div> (l (id_ "altab") (ti 0) (role "tabpanel") (cons "hidden" (not (= *Tab "altab"))) )
          (<section> (c "AlApps_ bgwhi- mt8-" *Wam)
            (let Alts (by '((X) (get X '.ord)) sort (collect '.thi '+Al O))
              (when Alts
                (<h1> "bb- Fcb_ fs3xl-" (prin (pack "Alternatives to " N " for"))
                  (let *Style "GreLnk_" (<href> " all platforms" "http://gnu.org"))
                  " with any licence"))
              (<div> "flex- flexauto-"
                (<section> "Al_ md:w3/5-"
                 (alts Alts T
                  (l (hxboost) (hxsel ".DesAndAlts_") (hxtg ".DesAndAlts_"))))
                (t "aside" "w2/5- m4- px4- hid- md:block- bl-"
                  (let C "fs3xl- Fcb_ mb4-"
                    (<section>
                      (<h2> C "What's in this list?")
                      (<p> "fsmd- cgra7-"
                        (prin (pack "Alternatives to " (cap N) " for Linux, BSD, Windows, Mac,
                            postmarketOS and more.) Filter by license to discover only free or
                          Open Source alternatives. This list contains a total of 20
                          apps similar to " (cap N) "."))))
                  (<section> NIL
                    (<h2> C "Sort alternatives")
                    (let (Di (makeDisney "GreLnk_")
                        Item '((X) (<li> NIL (Di X))))
                      (<ul> NIL
                        (Item "Sort by rank")
                        (Item "Recent popularity")
                        (Item "Recently added"))))
                  (<section> NIL
                    (<h2> C "Filter by tags")
                    (<ul> (role "menu")
                      (for Tag '("Discontinued" "desktop-environment" "desktop-environments"
                          "window-manager" "lightweight" "customizable" "x-server"
                          "extensible" "gnome-fork" "lgpl" "shell-replacement" "unix-like"
                          "full-text-search" "optimized-for-fastboot-mode" "extensions"
                          "identi.ca" "optimal-performance" "fork" "gnome-2" "lxde"
                          "open-source-software" "multiple-desktops" "gnome" "tile"
                          "window-snapping" "aero-snap" "x-window-system" "pc-bsd"
                          "desktop-customization" "desktop-enhancement")
                        (<li> NIL
                          (<an> (l "GreLnk_" '(title . "tag") '(data-filter-category . "Tag")
                              (nofollow) (href "#")) Tag)))))
                  (<section> "mt16-"
                    (<p> "fs3xl- Fcb_ flex- aic-" "Reviews"
                      (let *Style "fsbase- ml4- bggra2- pt1- px2- cgre8- h:cgre4-"
                        (<href> "View all" "#")))
                    (<p> "rel- pl6 Fcr_"
                      (let *Style "fs2xl- cblu5-"
                        (<href> "XFCE is a lightweight desktop environment for Linux and BSD. It requires
                          few system resources and therefore runs faster on older/slower computers
                          than do some other desktop environments, such as KDE..."
                          "/software/xfce/reviews/#post-27349")))
                    (let *Style "sr- fsxs- block- ml6- my2- h:tdu-"
                      (<href> "See why people like Xfce 😍" (mkap *U_SOFT "xfce/reviews/")))
                    (let *Style "fssm- block- taright- GreLnk_"
                      (<href> "> Post your review" "#loginDialog"))))
                (<section> "mb2-"
                  (<h2> "Fcb_ fs4xl-" "In lists")
                  (<div> "CusIteList_ spacey6-"
                    (for C (collect '.thi '+Cl O)
                      (with C
                        (<div> NIL
                          (<div> NIL
                            (<img> (: .img) "Custom list logo" NIL 700 800)
                            (<div> "p8- bggra1-"
                              (<span> "Fcb_ fssm- cgra7-" (ht:Prin " LIST BY " (: .nm)))
                              (<h2> "Fcb_ fs3xl- cgra6- lh1- mt4-" (disney (: .des)) )
                              (<h3> "Fcb_ fssm- cgra7- mt4-"
                                (prin "List with " (: .na) " Apps")))))))))
                (recentActivities 4 NIL NIL O T))))))
      (<div> (l (c "mt8- mb8-" *Wam) (id_ "ctab")
          (ti 0) (role "tabpanel") (cons "hidden" (not (= *Tab "ctab"))))
        (message "COMMENTS" "This section is under construction."))
      (<div> (l (id_ "actab") (ti 0) (role "tabpanel")
          (cons "hidden" (not (= *Tab "actab"))))
        (<section> (c "mt6-" *Wam)
          (recentActivities 10 (pack (cap N) " Activity Log") NIL O)))
      ))))
(noLint '_read '@R)


# select multiple
(de <selectm> (Lst "Var" Flg Id)
  (let ((Sel Opt End) *XhtmlSelect)
    (micro Sel
      (space)
      (htmlVar "Var")
      (when Id (prin "id=\"" Id "\""))
      (prin " multiple"))
    (for "X" Lst
      (let "V" (if (atom "X") "X" (car "X"))
        (let
          (ATTR (and (pair "X") (pair (cdr "X")) (car @))
            TITLE (and (pair "X") (fin "X")) )
          (micro Opt
            (cond
              ((member "V" (htmlVal "Var")) (prin " selected=\"selected\""))
              (Flg (prin " disabled=\"disabled\"")) )
            (ht:Prin "V") ) ) ) )
    (micro End) ) )

(de printJsonMine (Item)
   (cond
      ((atom Item) (if Item (print @) (prin "{}")))
      (T
         (prin "{")
         (map
            '((X)
               (print (caar X))
               (prin ": ")
               (printJsonMine (cdar X))
               (and (cdr X) (prin ", ")) )
            Item )
         (prin "}") ) ) )

# (setq a "raz")
# (setq b "dwa")
# (urls '(a b)) -> "{\"a\": \"raz\", \"b\": \"dwa\"}"
(de urls (Lst)
 (pack (make (output (link @@) (printJsonMine (mapcar '((X) (cons (name X) (eval X))) Lst))))) )

# must use this, coz both name and value must be provided, otherwise eg without
# value this can be interpreted as class name, a bug!
(de ds (Name Value)
 (when (and Name Value)
  (cons (pack "data-" Name) (pack Value))))
# ds "flag"
(de dsf (Name)
 (when Name
  (let V (pack "data-" Name) (cons V V))))

# div without whitespace after it
(de <divnw> (Attr . Prg)
   (tag "div" Attr 2 Prg) )

(de edit ()
  (t "body" (l (ds "thing" *N) (ds "urls" (urls (what "*U_@"))) (ds "tmpdir" *ImgDirTmp) (when (getl '*EdErr) "errors"))

    (<div> (id_ "my-dz-template")
     (<div> (l "dz-preview dz-file-preview")
     (<div> "dz-image" (t "img" (dsf "dz-thumbnail")))
     # (<div> "dz-details"
     #  (<div> "dz-filename" (t "span" (dsf "dz-name")))
     #  (<div> "dz-size" (t "span" (dsf "dz-size"))))
     (<div> "dz-filename" (t "span" (l (dsf "dz-name") "hid-")))
     (<div> "dz-progress" (t "span" (l (dsf "dz-uploadprogress") "dz-upload")))
     (<div> "dz-success-mark" (t "span"))
     (<div> "dz-error-mark" (t "span"))
     (<div> "dz-error-message" (t "span" (dsf "dz-errormessage")))))

    (<div> "Logo_ p8- bgtea5- flexc-"
      (<an> (l "block-" (href "/")) (eval *Logo)))
    (<div> "mx3- lg:mx0- flexc- mt6-"
      (<div> "w100%- maxwmdd-"
        (<h1> "Fcb_ fs5xl- flexc-" "Common Information")
        (<post> NIL NIL
          (let (EC "bred6- bgred2-"
              Legend '((X) (t "legend" "Fcb_ fsxl- w100%- tacenter-" X))
              C "b- bgra4- Fcb_ p2- bggra1- cgra5- w100%-"
              C2 "block- Fb_"
              CF "mt10- spacey6-"
              Inf '((X) (<div> "cgra6- fsxs-" X))
              CBE "This field cannot be empty.")
            (t "fieldset" CF
             (let? Errors (getl '*EdErr)
              (<ol> "cred6-" "THERE WERE ERRORS. CORRECT THEM BEFORE SUBMITTING YOUR FORM."
               (let N 1
                (for Err (reverse Errors)
                 (<an> (l (href (pack "#" (cdr Err))) "block- cred6-")
                  (prin (pack "* error " N)))
                 (inc 'N)))))
              (letev '*Dn
                (<div> NIL
                  (t "label" (l (cons 'id V) C2) "Name (required)"
                    (Inf "Official name with correct spelling and casing.")
                    (when E 
                      (<p> "cred6- Fcb_"
                        (cond ((= "emp" E) (prin CBE))
                          ((= "nameTaken" E) (prin "Name taken")))))
                    (let *Style (c C (when E EC)) (<field> NIL V)) )))
              (letev '*Blurb
                (<div> NIL
                  (t "label" (l (cons 'id V) C2) "Short description (required)"
                    (when E (<p> "cred6- Fcb_" CBE))
                    (t "textarea" (l (c "Blurb_" C (when E EC)) (cons 'name V)
                        '(rows . 3) '(maxLength . "250") '(wrap . "soft")
                        '(onchange . "return fldChg(this)")) (ht:Prin (val V)))
                    (<div> "flex- jce- aic- fsxs-" "142 characters left"))))
              (<inp> (l (type_ "hidden") (cons 'name '*ImgDirTmp)
                (cons 'value *ImgDirTmp)))
              (<div> NIL (t "label" (l '(for . "dzimgs") C2) "Pictures")
               (<div> (l (cons 'id "dzimgs") (c "Thumbs_ dropzone"))))
              # (t "label" C2 "Logo"
              #  (<div> "w1/5-" (<div> (l (cons 'id "dzlogo") (c " dropzone")))))
              (<div> NIL
               # this elt has two labels, and it's ok
               (t "label" (l C2 '(for . "logo")) "Logo")
               (t "label" '((for . "logo") "block- w32- h32- b- flexc-")
                (<div> "tacenter-"
                  (<inp> (l (id_ "logo") (type_ "file") (name_ "file")
                  '(accept . "image/*")  "block-") )
                  (<but> (l (type_ "button") (value "remove") "Fb_ fssm- hid-") "Remove")
                  (<div> '"ClickToUpLogo_ hid- p4-" "Click to upload logo"))))
              (letev '*Pricing
                (<div> NIL
                  (t "label" (l (cons 'id V) C2) "Pricing (required)"
                    (when E (<p> "cred6- Fcb_" "This field must be selected."))
                    (let *Style (c C (when E EC))
                      (<select>
                        '(("not_selected" (label . "Not selected")) ("free" (label
                              . "Free")) ("freep" (label . "Free for personal use"))
                          ("freel" (label . "Free with limited functionality"))
                          ("commercial" (label . "Commercial"))) V)))))
              (letev '*OpenSource
                (<div> NIL
                  (t "label" (l (cons 'id V) C2) "Is it open source (required)"
                    (when E (<p> "cred6- Fcb_" "This field must be selected."))
                    (let *Style (c C (when E EC))
                      (<select>
                        '(("not_selected" (label . "Not selected")) ("yes" (label
                              . "Yes")) ("no" (label . "No"))) V)))))
              (letev '*Pl
                (<div> NIL
                  (t "label" (l (cons 'id V) (c C2 (when E "Error_"))) "Platforms (required)"
                    (when E (<p> "cred6- Fcb_" "This field must be selected."))
                    (let *Style (c C (when E EC))
                      (<selectm> (collect '.nr '+Pla NIL T '.nm) V NIL "platforms")))))
              (let S (when *Thing (by '((X) (get X '.ord)) sort (collect '.thi '+Al *Thing)))
               (t "label" "Al_ block- Fb_" "Alternatives"
                (<inp> (l "pebbles block-" (name_ "*Al")
                        (cons 'value
                         (glue "," (mapcar '((X) (get X '.al '.nm)) S)))))))
              (letev '*Desc
                (<div> NIL
                  (t "label" (l (cons 'id V) C2) "Description (required)"
                    (Inf "You can use some html for this field.")
                    (when E (<p> "cred6- Fcb_" CBE))
                    (t "textarea" (l (c "Desc_" C (when E EC)) (cons 'name V)
                        '(rows . 5) '(maxLength . "3250") '(wrap . "soft")
                        '(onchange . "return fldChg(this)")) (ht:Prin (val V)))
                    (<div> "flex- jce- aic- fsxs-" "142 characters left"))))
              )
            (let TextInp
              '(("Var" L I) (letev "Var" (<div> NIL (t "label" C2 L 
                      (Inf I)
                      (when E (<p> "cred6- Fcb_" CBE))
                      (let *Style (c C (when E EC)) (<field> NIL V)) ))))
              (t "fieldset" CF
                (Legend "Social media and author information")
                (TextInp '*Twitter "Twitter (optional)"
                  "Twitter name of the app or company.")
                (TextInp '*Facebook "Facebook (optional)"
                  "Facebook URL of the app or company.")
                (TextInp '*Company "Company/Author (optional)"
                  "Name of the company or individual that created the app.")
                (TextInp '*CompanyUrl "Company/Author URL (optional)"
                  "Website of the company or individual that created the app.")))
            (t "fieldset" CF
              (Legend "Meta tags")
              (letev '*GameSeries
                (<div> NIL
                  (t "label" C2 "Game Series (optional) "
                    (let *Style (c "b- bgra4- Fcb_ p2- bggra1- cgra5- ml2-"
                        (when E EC))
                      (<check> V))))))
            )
          (<div> "flex- spacex2- mt4- mb3-"
            (let Sub
              '((Val) (t "input" (l (name_ "*ESubmit") (type_ "submit")
                    (value Val) 
                    (c "cwhi- Fcb_ h12- md:w32- brsm- w100%- block- bggre7-"
                      "h:bgbla- f:bgbla-") )))
              (Sub "Cancel") (Sub "Submit"))))
        ))
        (<div> (l "modal" (id_ "Gear.") (ahf))
         (<div> (l "modal__overlay" (ti "-1") '(data-micromodal-close . "true"))
          (<div> (l "modal__container" (role "dialog") '(aria-modal . "true") (alb "Gear.-title"))
           (<div> (l "modal__content" (id_ "Gear.-content"))
            "Loading..."))) )
    ))
(noLint 'edit 'V)
(noLint 'edit 'E)

# (o "all things: " (collect '.nr '+Th NIL T '.nm))

# make thing name using its display name
(de makeName (X)
  (pack (leafre (chop (lowc X)) " " "-")))

(de ifpost ()
 (cond
  ((= *ESubmit "Submit")
   (when (sp? *Dn) (with '*EdErr (set (:: *Dn) "emp")))
   (when (sp? *Blurb) (with '*EdErr (set (:: *Blurb) "emp")))
   (when (and *Create (db '.nm '+Th (makeName *Dn)))
    (with '*EdErr (set (:: *Dn) "nameTaken")))
   (when (= "not_selected" *Pricing) (with '*EdErr (set (:: *Pricing) "emp")))
   (when (= "not_selected" *OpenSource) (with '*EdErr (set (:: *OpenSource) "emp")))
   (when (< (length *Pl) 1) (with '*EdErr (set (:: *Pl) "emp")))
   (when (sp? *Desc) (with '*EdErr (set (:: *Desc) "emp")))
   (when (not (getl '*EdErr))
    (let? O (if *Edit *Thing (request '(+Th) '.nr (genKey '.nr '+Th)
                              '.nm (makeName *Dn)))
     (when (not (mis> O '.dn *Dn)) (put> O '.dn *Dn))
     (when (not (mis> O '.blu *Blurb)) (put> O '.blu *Blurb))
     (when (not (mis> O '.pri *Pricing)) (put> O '.pri *Pricing))
     (let OS (if (= "yes" *OpenSource) T NIL)
      (when (not (mis> O '.os OS)) (put> O '.os OS)))
     (let (A1 (collect '.thi '+Al *Thing *Thing '.al '.nm)
           A2 (uniq (mapcar pack (split (chop *Al) ",")))
           Deleted (diff A1 A2)
           Added (delete (get O '.nm) (diff A2 A1)))
      (o A1)
      (o A2)
      (o Deleted)
      (o Added)
      (for X Deleted
       (lose> (db '.al '+Al (db '.nm '+Th X) '.thi O)))
      (for X Added
       (when
        (db '.nm '+Th X)
        (request '(+Al) '.nr (genKey '.nr '+Al) '.thi O '.al  @)))
      (for (I . V) A2
       (when (db '.nm '+Th V)
        (put!> (db '.al '+Al (db '.nm '+Th V) '.thi O) '.ord I))))
     (put> O '.pla
      (mapcar '((Pl) (db '.nm '+Pla Pl)) (uniq (>lst *Pl))))
     (when (not (mis> O '.des *Desc)) (put> O '.des *Desc))
     (let (R '.twi V *Twitter) (when (not (mis> O R V)) (put> O R V)))
     (let (R '.fb V *Facebook) (when (not (mis> O R V)) (put> O R V)))
     (let (R '.com V *Company) (when (not (mis> O R V)) (put> O R V)))
     (let (R '.cu V *CompanyUrl) (when (not (mis> O R V)) (put> O R V)))
     (let (R '.gs V (when (pair *GameSeries) (any (cadr *GameSeries))))
      (when (not (mis> O R V)) (put> O R V)))
     (commit)
     (let (Dir (imgDir (get O '.nm))
           Old (pack Dir "_OLD")
           TmpDir (imgDirTmp *ImgDirTmp) )
      (mvdir Dir Old)
      (cpdir TmpDir Dir)
      (rmdir Old)
      (rmdir TmpDir))
      (redirect (mkap *U_SOFT (get O '.nm))))))
  ((= *ESubmit "Cancel")
   (rmdir (imgDirTmp *ImgDirTmp))
   (redirect (mkap *U_SOFT (get *Thing '.nm))))))

(cond
  (*Query
    (setq *QThings (solve (leafre '((db .nm +Th "XXX" @R)) "XXX" *Query) @R))
    (let O (car *QThings)
      (when (and (= (length *QThings) 1) (= *Query (lowc (get O '.dn))))
        (redirect (mkap *U_SOFT (get O '.nm)))))
    (html 0 '("/m.css")
      (_menu)
      (bigLogoSec)
      (t "main" "BROWSE PAGE"
        (<div> (c "mt8-" *Wam)
          (<h1> "bb- Fcb_ fs3xl-" "Apps for" (disney " all platforms" "GreLnk_"))
          (<div> NIL
            (if (gt0 (length *QThings))
              (alts *QThings NIL (l (hxboost)))
              (message "Unfortunatelly, no such thing has been found")
              ))))
      (js "js/htmx-1.9.12.min.js")
      (js "js/htmx-head.js")
      (js "js/util.js")
      (js "js/menu.js")))
  ((or (= *Like "true") (= *Unlike "true"))
   (if (loggedUser)
    (let (O (any *likBoxO) G (= *likBoxG "true") C *likBoxC)
      (cond
       (*Like (addLikes O (loggedUser)) (likBox O G C))
       (*Unlike (delLikes O (loggedUser)) (likBox O G C))))
    (saveToSes "WantedUrl" *Url)
    (redirToLogin)))
  ((or *Create *Edit)
   (if (loggedUser)
    (if *Post
     (ifpost)
     # stuff below is for both *Create and *Edit, when page first opened (GET
     # request) empty out *IMGDIRTMP, for logged user this would clear just his
     # data, not whole tmp/img dir
     (rmdir *IMGDIRTMP) (mkdir *IMGDIRTMP)
     (setq *ImgDirTmp (randStr 15))
     (when *Edit (with *Thing
                  (setq *Dn (: .dn) *Blurb (: .blu) *Pricing (: .pri)
                   *OpenSource (if (: .os) "yes" "no")
                   *Pl (mapcar '((X) (get X '.nm)) (>lst (: .pla)))
                   *Desc (ht:Pack (chop (: .des)) T) *Twitter (: .twi)
                   *Facebook (: .fb) *Company (: .com) *CompanyUrl (: .cu)
                   *GameSeries (: .gs))
                  (cpdir (imgDir (: .nm)) (imgDirTmp *ImgDirTmp)))))
    (saveToSes "WantedUrl" *Url)
    (redirToLogin))
    (html 0 '("/m.css" "/css/choices.css" "/css/dropzone.min.css")
      (edit)
      (js "js/util.js")
      (js "js/choices.js")
      (js "js/Sortable.min.js")
      (js "js/dropzone.min.js")
      (js "js/dropzone.js")
      (js "js/micromodal.0.4.10.js")
      (js "js/edit.js")))
  (*Thing
    (addHttpHeader "PageType: Thing\r")
    (html 0 '("/css/lightbox.css" "/m.css") # READ
      (_menu)
      (bigLogoSec)
      (_read *Thing)
      (js "js/util.js")
      (js "js/menu.js")
      (js "js/lightbox.js")
      (js "js/tabs.js")
      (js "js/htmx-1.9.12.min.js")
      (js "js/htmx-head.js")
      (js "js/thing.js")))
  (T (redirect "/")))

(lintfile)
