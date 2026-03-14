# server file paths
(setq *IMGDIR "imgs/")
(setq *IMGDIRTMP "tmp/imgs/")
(setq *ORDERFILE "order")
(setq *FIXTURES (pack *IMGDIR "/fx"))
# URLS
(setq *U_IMGADD "imgadd")
(setq *U_IMGUPORD "imgupdateorder")
(setq *U_IMGDEL "imgdel")
(setq *U_SEARCH "search")
(setq *U_SOFT "software")
(setq *U_LIKE "like")
(setq *U_NEWAPP "newapp")
(setq *U_EDIT "edit")
(setq *U_LOGOADD "logoadd")
(setq *U_LOGIN "login")
(setq *U_LOGOUT "logout")
(setq *U_PASSREMIND "pr")
# COOKIES
(setq *C_SID "s") # session

(de htStyle (Attr)
 (cond
  ((and Attr (atom Attr))
   (prin " class=\"")
   (ht:Prin Attr)
   (prin "\"") )
  ((and (cdr Attr) (atom (car Attr)) (atom (cdr Attr)))
   (if (= (car Attr) (cdr Attr))
     (prin " " (car Attr))
     (prin " " (car Attr) "=\"")
     (ht:Prin (cdr Attr))
     (prin "\"")))
  (T (mapc htStyle Attr)) ) )

# debug functions
# print atoms and eval functions
# (de o "Var" (out 2 (for "E" "Var" (if (atom "E") (prin "E" " ") (printsp (eval "E")))) (prinl)))
(de oof "Var" (out 2 (for "E" "Var" (printsp (eval "E"))) (prinl)))
# print names and vals of all given vars (GREAT)
(de oo "Var" (out 2 (for "E" "Var" (prin "E" " ") (printsp (eval "E"))) (prinl)))
# same as above with file name prepended (GREAT)
(de o "Var" (out 2 (prin (cadr (file)) " ") (for "E" "Var" (prin "E" " ") (printsp (eval "E"))) (prinl)))
(de lintfile () (when (lintAll) (oof "errors:" @)))

# make list not accepting NILs
(de l @ (make (while (args) (when (next) (link @)))))

# get first N objects from Relation, if Rev? is T do reverse
(de getFirst (N Rel Rev?)
  (make (let Q (goal (list (list 'select '(@R)
            (list (list '.nr Rel (when Rev? '(T . NIL)))))))
      (do N (NIL (prove Q)) (bind @ (link @R))))))
(noLint 'getFirst)
# eg. (getFirst 3 '+Th)
# will get objects with nr 1, 2 3 (from oldest)
# eg. (getFirst 3 '+Th T)
# will get objects with nr 29, 28, 27 (from newest)

(de mapd (F L)
 (let (Res (mapcar '((x)(F x)) L))
  (if (fin L)
      (conc Res (list (F (fin L))))
      Res ) ) )

(de leaf1 (Fn Tree)
 (cond
  ((atom Tree) (Fn Tree))
  (T (mapd '((x)
               (leaf1 Fn x))
      Tree))))

# replace atom A with B and C with D anywhere in list
(de leafre (Lst A B C D)
 (leaf1 '((X)
          (cond
           ((= X A) B)
           ((= X C ) D)
           (T X)))
  Lst))

# check if char is aphanumeric
(de alnu (Char)
   (member Char
      (chop "abcdefghijklmnopqrstuvwxyz123456789")))
(test '("7" "8" "9") (alnu "7"))

# is X suffix of Word? If yes return index
(de suf? (X W)
  (offset (chop X) (chop W)))
(test 3 (suf? "gra7" "bggra7"))

# wrap atom in list or return list
(de >lst (X)
 (if (pair X) X (l X)))

# void element
(setq voi (copy tag))
(rid 'voi '(prin ">"))
(patch voi '(prin "</" Nm ">") '(prin "/>") )
(de <voi> (Nm Attr . Prg)
   (voi Nm Attr 2 Prg) )

(de al (X) (cons "aria-label" X))
(de alb (X) (cons "aria-labelledby" X))
(de ah () (cons "aria-hidden" "true"))
(de ahf () (cons "aria-hidden" "false"))
(de ac (X) (cons "aria-controls" X))
(de aex (X) (cons "aria-expanded" X))
(de ast () (cons "aria-selected" "true"))
(de ti (X) (cons "tabindex" X))
(de role (X) (cons "role" X))
(de id_ (X) (cons "id" X))
(de name_ (X) (cons "name" X))
(de type_ (X) (cons "type" X))
(de value (X) (cons "value" X))
(de href (X) (cons "href" X))
(de style (X) (cons "style" X))
(de hxboost (X)
 (if (not X)
  (cons "hx-boost" "true")
  (cons "hx-boost" "false")))
(de hxsel (X) (cons "hx-select" X))
(de hxtg (X) (cons "hx-target" X))
(de hxswap (X) (cons "hx-swap" X))
(de packJsonMine (Item)
 (pack
  (make
   (recur (Item)
    (cond
     ((atom Item) (link (if Item
         (if (flg? @) (if Item "true" "false")
          (if (str? Item) (sym Item) (sym (sym Item)) ))
         "{}")))
     ((atom (car Item))
      (link "[")
      (map
       '((X)
         (recurse (car X))
         (and (cdr X) (link ", ")) )
       Item )
      (link "]") )
     (T
      (link "{")
      (map
       '((X)
         (link "\"")
         (link (sym (caar X)))
         (link "\": ")
         (recurse (cdar X))
         (and (cdr X) (link ", ")) )
       Item )
      (link "}") ) ) ) ) ) )
(de hxvals (X)
 (cons "hx-vals" (packJsonMine X)))
(de hxpost (X) (cons "hx-post" X))
(de hxencm () (cons "hx-encoding"  "multipart/form-data"))

# aliases
(setq t <tag>)
(setq fir car)
(setq sec cadr)
(setq thir caddr)

# widths and margins
(de *Wam
  "mx4-
   md:w46rem- md:mxauto-
   lg:w58rem-
   xl:w62rem-
   xxl:w70rem-")

# del consecutive X's in list
# NOTE: cons creates a list, I can really replace it with "list"
(de compr (X Lst)
 (mapcon
    '((L)
       (unless (and (= (car L) X) (= (cadr L) X))
          (cons (car L)) ) )
    Lst ) )
(test '("a" "/" "b" "/") (compr "/" '("a" "/" "/" "/" "b" "/" "/")))

(de comprsp (Lst) (compr " " Lst))
(test '("a" " " "b" " ") (comprsp '("a" " " " " " " "b" " " " ")))

# make path for file and dir
# Use it to avoid mistakes with repeated slashes, missing slashes, and NIL
# arguments that all can delete different file or dir!
(de mkp @
 (when (fully bool (rest))
   (pack (compr "/" (chop (glue "/" (rest)))))))
(test "raz/dwa/trzy/czt/pie" (mkp "raz//" "//dwa////////" "trzy" "czt" "//pie"))
(test "/raz/dwa/" (mkp "/raz/" "dwa/"))
# make absolute path
(de mkap @
  (pack "/" (apply mkp (rest))))
(test "/raz/dwa/trzy" (mkap "raz" "dwa" "trzy"))

# join all strings, compress all whitespace, then trim leading and trailing
# whitespace
(de c @
 (let (L (comprsp
          (mapcar '((X)(if (sp? X) " " X))
          (chop
           (glue " " (rest)))))
       L (if (sp? (car L)) (cdr L) L)
       L (if (sp? (last L)) (head -1 L) L) )
  (pack L)))
(test "raz dwa trzy czt" (c "raz  dwa " "trzy" "czt "))

(de pri (Str)
  (prin (c Str)))

(de <header> (Attr . Prg)
   (tag "header" Attr 2 Prg)
   (prinl) )

(de <section> (Attr . Prg)
   (tag "section" Attr 2 Prg)
   (prinl) )

(de <article> (Attr . Prg)
   (tag "article" Attr 2 Prg)
   (prinl) )

(de <inp> X
  (eval (append '(<voi> "input") X)))

(de <an> (Attr . Prg)
   (tag 'a Attr 2 Prg)
   (prinl) )

(de <but> (Attr . Prg)
   (tag 'button Attr 2 Prg)
   (prinl) )

(setq *Logo '(<img> (mkap *FIXTURES "site-logo.svg") "LOGO"))

(setq *Platforms
  '(("Web"
    (("Software as a Service (SaaS)" "software-as-a-service-(saas)")
     ("Online" "online") ("Self-Hosted" "self-hosted")))
   ("Desktop" (("Windows" "windows") ("Mac" "mac") ("Chrome OS" "chrome-os")))
   ("Mobile"
    (("iPhone" "iphone") ("Android" "android") ("Windows Phone" "windows-phone")
     ("Blackberry" "blackberry") ("Blackberry 10" "blackberry-10")))
   ("Tablet"
    (("iPad" "ipad") ("Android Tablet" "android-tablet")
     ("Windows S" "windows-s") ("PlayBook" "playbook")
     ("Kindle Fire" "kindle-fire")))
   ("Tv"
    (("Apple TV" "apple-tv") ("Roku" "roku") ("Fire TV" "fire-tv")
     ("Chromecast" "chromecast")))
   ("Indie / Classic"
    (("Windows Mobile" "windows-mobile") ("Java Mobile" "java-mobile")
     ("Symbian S60" "symbian-s60") ("HP webOS" "hp-webos") ("Haiku" "haiku")
     ("AmigaOS" "amigaos") ("MorphOS" "morphos") ("AROS" "aros")))
   ("Wearable"
    (("Apple Watch" "apple-watch") ("Android Wear" "android-wear")
     ("Pebble" "pebble")))
   ("Console"
    (("Nintendo Switch" "nintendo-switch") ("Playstation" "playstation")
     ("Xbox" "xbox")))
   ("Vr"
    (("HTC Vive" "htc-vive") ("Oculus Rift" "oculus-rift") ("OSVR" "osvr")
     ("Playstation VR" "playstation-vr") ("Gear VR" "gear-vr")
     ("Daydream" "daydream")))))

# TODO: fix group and group-hover
(de platDrop (Rows)
 (let (row '((Header Plats LastRow?)
             (<li> (when (not LastRow?) "mr3- mb1-")
              (<h4> "cwhi-" (prin (uppc Header)))
              (<ul> "flex- flexw-"
               (loop
                (NIL (car Plats))
                (<li> (c "cgra4- pr1-" (when (cdr Plats) "mr1-"))
                 (<an> (l "h:cwhi- G_"
                 (href (pack  "/platform/" (cdar Plats)))) 
                  (ht:Prin (caar Plats))
                  (<span> "ctea3- Ghcwhi_" " 15.9k")
                  (when (cdr Plats) (prin ","))))
                (++ Plats))))))
  (<section> (c "PlDr_ hid- bgtea9- py10-")
   (<ul> (c "fsbase- cgra6- jcsa- md:flex- " *Wam)
    (loop
     (NIL (car Rows))
     (eval (row (fir (fir Rows)) (sec (fir Rows)) (not (cdr Rows))))
     (++ Rows))))))

(de bigLogoSec ()
 (<header> "bgtea5- py4- md:py6-"
  (<h1> "sr-" "Header")
  (<div>
   (c "md:flex- jcsb- aic-" *Wam)
   (t "a" (l "hid- md:block- md:w5/12-" (href "/"))
    (eval *Logo))
   (t "form" (l "flex- jcc- md:w6/12- rel-" (name_ "search")
              '(action . "/search?q=") '(autocomplete . "off"))
    (<inp> (l "search-input- w5/6- h12- px4- brl1-"
            (name_ "q") '(placeholder . "Find an alternative to...")
            (role "combobox") (alb "searchbutton") (ac "algolia-dropdown")
            (aex "false")))
    (<but> (l (id_ "searchbutton") (type_ "submit") (value "Search")
            "bggre7- h:bgbla- f:bgbla- cwhi- br1- fwbold- minwmc-
            px2- w1/6- h12- flexs0-") "Search")
    (<div> (l (id_ "algolia-dropdown")
            (role "listbox")
            "algolia-dropdown abs- bgwhi- w100%- mt4- br1-
            py1- hid- top100%- z50-")
     (<ul> "dynamic-rows")
     (<div> (c "up-arrow- cwhi- fillc- abs- insetx0-"
             "top0- w6- h6- mxauto-")
      (t "svg" '(viewbox . "0 0 571.4 1000")
       (t "path" '(d . "M571 679q0 14-10 25t-25 10H36q-15 0-25-10T0
                   679t11-26l250-250q10-10 25-10t25 10l250 250q10 11 10 26z") ))))))))

(de fontlnk (Href)
   (<voi> "link"
      (l '(rel . "preload") (href Href)
         '(as . "font") '(crossorigin . "anonymous"))))

(de csslnk (Href)
   (<voi> "link"
      (l (href Href) '(rel . "stylesheet") (type_ "text/css")) ) )

(de fonts ()
   (l (fontlnk "/fonts/ProximaNovaCondSemibold.otf")
      (fontlnk "/fonts/ProximaNovaCondRegular.otf")
      (fontlnk "/fonts/ProximaNovaRegular.otf")
      (fontlnk "/fonts/ProximaNovaSbold.otf") ) )

# additional head stuff
(setq headStuff '(
   # (t "title" NIL "title1")
   ))

# (setq headStuff
#  '((<tag> "script" (cons "src" "https://unpkg.com/htmx.org@1.9.12"))))

(de head_ Lst
 (t "head" (cons "hx-head" "replace")
  (<voi> "meta"
   (l (name_ "viewport")
     '(content . "width=device-width, initial-scale=1")))
  (fonts)
  (<voi> "link"
   (l '(rel . "shortcut icons")
     (type_ "image/png")
     (href "/fixtures/favicon-16x16.png")))
  (htPrin Lst 3)
  (htPrin headStuff 3)) )
(noLint 'head_ 'headStuff)
 
(de js (Path)
   (<tag> "script" (l (type_ "text/javascript") (cons "src" (pack "/" Path)))))

(de pageHead (Ttl Css)
 (head_
   (t "title" NIL (if Ttl (prin "myaltnetxyz: " Ttl) "myaltnetxyz"))
   (<voi> "meta" '(charset . "UTF-8") NIL)
   # (mapc javascript *JS)
   (t "link" (l '(rel . "shortcut_icon") (href "/favicon.ico")))
   (mapc js *JS)
   (for C Css (csslnk C)) ) )

# EXAMPLE
# (html 0 '("/m.css")
#  (<h1> NIL "you've logged in"))
(de html (Upd Css . Prg)
   (httpHead NIL Upd)
   (let ((Beg Html NIL Body End) *XhtmlHtml)
      (ht:Out *Chunked
         (micro Beg)
         (let LANG (or *Lang "en")
            (micro Html) )
         (pageHead "Title1" Css)
         (micro Body
           (htPrin Prg 3) )
         (micro End) ) ) )

(setq *Hover "f:ctea1- h:ctea1-")
(de menu (LoggedUser ProfileVersion)
 (t "nav" "bgtea8-"
  (<h1> "sr- bgwhi-" "Navigation")
  (<div> (c "ctea3- Fcr_" *Wam )
   (<ul> "flex- flexw- aic-"
    (<li> (c (unless ProfileVersion "md:hid-") "mr2-")
     (t "a" (href "/")
      (let *Style "w28- minw20- px2- py2-"
       (eval *Logo)) ) )
    (unless ProfileVersion
     (<but> (c "PlBu_ px2- py2-" *Hover) "PLATFORMS") )
    (let C "mlauto-"
     (if LoggedUser
      (<li> (c "Menu1Cont- rel-" C)
       (<but> (c "Menu1But_ block- px2- py2- fssm-" *Hover) LoggedUser)
       (<ul> "Menu1_ w36- bgwhi- cbla- shadowlg- abs- top100%-
        right0- z50- hid-"
        (let (C "ib- w100%- p2- h:bggra2-"
              C2 "p2- cgra3- h:bggra2-")
         (<li> "bb-"
          (<an> (l C (ti "-1") (href "/profile")) "Profile"))
         (<li> NIL (<div> C2 "Messages"))
         (<li> NIL (<div> C2 "Account Settings"))
         (<li> "bb-" (<div> C2 "Manage Profile"))
         (<li> "bb-"
          (<an> (l C (ti "-1") (href (mkap *U_NEWAPP)))
           "Add new application"))
         (<li> "bb-"
          (<an> (l C (ti "-1") (href (pack (mkap *U_LOGOUT) "?*NextUrl=" (or *Url "/")))) "Log out")))))
      (<li> C # user not logged
       (<ul> NIL
        (<an> (l (id_ "menubar-login") (c "block px-2 py-2 flex" *Hover)
                (href (pack "/login?*NextUrl=" (or *Url "/")) ))
         "Log in"))))))))
    (platDrop *Platforms))

(de downArIcon ()
 (t "svg" '((viewbox . "0 0 64 64") (width . "100%") (height . "10"))
    (t "path" '(d . "M0 0 L32 0 L64 0 L32 32 Z"))))

(de plusIcon (X)
 (t "svg" (l '(viewbox . "0 0 834 1000") X)
    (t "path" '(d . "M729 396q44 0 74 31t31 73-31 73-74 30l-208-3v212q0 43-30 73t-75
     31-73-31-30-73l3-212-212 3q-44 0-74-30T0 500t30-73 74-31h212l-3-209q0-42
     30-73t73-31 75 31 30 73v209h208z"))))

# thing link: name, display name
(de <tl> (N DN C Att)
 (when N (<an> (append (l C (href (mkap *U_SOFT N))) Att) (ht:Prin (if DN DN N)))))

# capitalize first letter
(de cap (X) (pack (append (l (uppc (car (chop X)))) (nth (chop X) 2))))

(de makeDisney (@C)
 (curry (@C) (Alt) (let *Style @C (<href> Alt "https://disney.com"))))
(de disney (Alt C) (let *Style C (<href> Alt "https://disney.com")))

(de nofollow () (cons "rel" "nofollow"))

# bottom link
(de botLink (Href Tex Icon C)
 (<div> (c "taright- mt5-" C)
  (<span> (c "ib- w3- h3-" Icon))
  (<an> (l "ib- ml1-" (href Href)) Tex)))

(de avatar (Acr Bg Url Uname C)
 (if Url
  (let *Style (c "brmax- w12- h12-" C)
   (<img> Url (when Uname (pack Uname "-image"))))
  (<div> (l (c "brmax- w12- h12- tacenter- cwhi- flexc- flexs0-" C)
          (when Bg (style (pack "background-color: #" Bg)))) Acr)))

# make activity text
# UN user name,  A activity, T1 thing1 name, T2 thing2 name
# XN xxx name, XL xxx link, DM dark mode
(de acTex (UN A T1 T2 XN XL DM)
 (<h2> NIL
  (let (CC '(() (if DM "cwhi- h:cgra4-" "cbla- h:cgra7-")) # common colors
        U '((X) (<an>
            (l (CC) (nofollow) (ti "0") (href "gnu.org"))
            (prin X)))
        Te '((X) (<span> (if DM "ctea2-" "cgra7-") (prin " " X " ")))
        Th '((X) (let *Style (CC)
            (<href> X (pack (mkap *U_SOFT (lowc X)))))))
   (cond
    ((pre? "liked" A) (U UN) (Te "liked") (Th T1))
    ((pre? "edited" A) (U UN) (Te "edited") (Th T1))
    ((pre? "added" A)
     (U UN) (Te "added") (Th T1) (let *Style (CC) (<href> XN XL))
     (Te "as a feature to") (Th T1)) 
    ((pre? "thinks this post" A)
     (U UN) (Te "thinks this post on") (Th T1) (Te "is helpful."))
    ((pre? "doesn't think" A)
     (U UN) (Te "doesn't think") (prin T2) (Te "is an alternative to") (Th T1))
    ((pre? "thinks thing2" A)
     (U UN) (Te "thinks") (prin T2) (Te "is an alternative to") (Th T1))
    ((pre? "agreed" A)
     (U UN) (Te "agreed on a comment on") (prin T2)
     (Te "as an alternative to") (Th T1)) ))))
#  (o (acTex "Bill" "liked"))
#  (o (acTex "Ann" "doesn't think" "KDE" "Xfce"))

# get last N activities for object O, if NIL for all objects 
# N num of act, H header, DM dark mode
# O thing obj, B show bottom link?
(de recentActivities (N H DM O B C)
  (<section> C
    (<h1> (c (when DM "cwhi-") "Fcb_ mb2- fs3xl-")
      (prin (or H "Recent Activities")))
    (<ul> "mb2- spacey2-"
      (let Acts
        (if O
          (make
            (let Q
              (goal '(@O O
                  (select (@R) ((.nr +Ac (T . NIL))) (same @O @R .thi))))
              (do N (NIL (prove Q)) (bind @ (link @R)))))
          (getFirst N '+Ac T))
        (for A Acts
          (with A
            (<li> (c "flex- jcfs- aic-" (if DM "bgtea6-" "bgra1- b-"))
              (with (: .usr)
                (avatar (: .ava) (: .avb) (: .avu) (: .nm) "my4- ml2- flexs0-"))
              (<div> "my4- ml4- Fb_ fssm-"
                (acTex
                  (: .usr .nm) (: .at .des) (: .thi .nm)
                  (: .th2 .nm) (: .xxn) (: .xxl) DM)
                (<div> "cgra7-" (prin (datSym (: .wih))))))))))
    (when B
      (botLink (pack (mkap *U_SOFT (get O '.nm)) "?tab=ac") "Show all activities"
        (if DM "RightArWh_" "RightArGr_")
        (if DM "cgra4- h:cwhi-" "GreLnk_")))))
(noLint 'recentActivities '@R)

(de message (Header Content)
  (<div> "mt4- b-"
   (<div> "fslg- Fb_ px4- py2- bggre6-" Header)
   (<div> "p4- bggre1-" Content)))

(de randStr (N)
 (let (L NIL R NIL)
  (loop
   (setq R (in "/dev/urandom" (rd 1)))
   (T (= N (length L)))
   (when (or (and (>= R 49) (<= R 57)) (and (>= R 97) (<= R 122))) (queue 'L (char R))))
  (pack L)))

(de imgOrder (Dir)
 (let? F (mkp Dir *ORDERFILE)
  (when (info F)
   (in F (make (while (line T) (link @)))))))
# Ord can be list of img names or single string interspersed
# with "^J" that came from JS, Ord can be NIL!
(de writeImgOrder (Dir ImgLst)
   (when (car (info Dir))
      (out (mkp Dir *ORDERFILE)
         (if (pair ImgLst)
            (for X ImgLst (prinl X))
            (prin ImgLst) ) )
      (imgOrder Dir) ) )
(de delImgInOrderLst (Dir Img)
 (when (and (car (info Dir)) Img)
  (let? Ord (imgOrder Dir)
    (del Img 'Ord)
    (writeImgOrder Dir Ord))))
(test '("raz" "dwa" "trzy") (writeImgOrder (tmp) '("raz" "dwa" "trzy")))
(test '("raz" "trzy") (delImgInOrderLst (tmp) "dwa"))

(de imgDir (Id)
 (mkp *IMGDIR Id) )
(de imgDirTmp (Id)
 (mkp *IMGDIRTMP Id) )

(de mkdir (X)
  (when X (call 'mkdir X)))
(de rmdir (X)
  (when (car (info X)) (call 'rm "-rf" X)))
(de mvdir (S D)
  (when (and (car (info S)) D)
   (call 'mv S D)))
(de cpdir (S D)
  (when (and (car (info S)) D)
   (call 'cp "-r" S D)))

# get all lines from file into list
(de fileLines (File)
 (when (info File)
  (in File (make (until (eof) (link (line T)))))))

(de addHttpHeader (H)
 (patch httpHead '(http1 Typ Upd File Att)
  (l 'prog '(http1 Typ Upd File Att) (l 'prinl H)) ))

(de loggedUser ()
 (get *Session '.usr))

# logged user name or email
(de loggedUserNm ()
 (when (loggedUser)
  (let O @ (if (get O '.nm) @ (get O '.em)))))

# get any session by id
(de session (Id)
  (db '.id '+Ses Id))

# get session from browser cookie
(de getBrowserSession ()
 # (o *Cookies)
 (session (cadr (assoc *C_SID *Cookies))))

# request (get or create new one) session with connecting browser
(de reqses ()
 (setq *Session (or (getBrowserSession) (createSession))))

# create session with connecting browser
(de createSession ()
 (let (Sid NIL)
  (loop
   (setq Sid (randStr 44))
   # (prinl Sid)
   (NIL (session Sid)))
  (cookie *C_SID Sid)
  (request! '(+Ses) '.id Sid '.ts (l (date) (time)) )))

# connect some session to user (ie user logged in)
(de sessionLogin (S Usr)
 (when (and S Usr)
  (put!> S '.usr Usr)))

# disconnect some session from user (ie user logged out)
(de sesLogout (S)
 (when S
  (put!> S '.usr NIL)))

# connect current session to user (ie user logged in)
(de curSesLogin (Usr)
 (when Usr
  (sessionLogin *Session Usr)))

# delete some session
(de dses (S)
  (when S
    (lose!> @)))

# delete current user session
(de dcreateSession ()
 (dses (getBrowserSession)))

# UnauthSes means "do it on browser session, not on user"
# save to session
# *Tmp83578 var is only used for property list, because 'let' deletes value of
# var but it leaves property list untouched
(de saveToSes (K V UnauthSes)
  (let? S (if UnauthSes *Session (or (loggedUser) *Session))
   (let Props (str (get S '.dat))
    (putl '*Tmp83578 Props)
    (put '*Tmp83578 K V)
    (put!> S '.dat (str (getl '*Tmp83578))))))
# get from session
# UnauthSes means for getting from browser session, not logged user data
(de getFromSes (K UnauthSes)
 (let? S (if UnauthSes *Session (or (loggedUser) *Session))
  (let Props (str (get S '.dat))
   (putl '*Tmp83578 Props)
   (get '*Tmp83578 K))))
# cut from session (get then delete)
(de cutFromSes (K UnauthSes)
 (let? S (if UnauthSes *Session (or (loggedUser) *Session))
  (let (Props (str (get S '.dat)) R NIL)
   (putl '*Tmp83578 Props)
   (setq R (get '*Tmp83578 K))
   (put '*Tmp83578 K NIL)
   (put!> S '.dat (str (getl '*Tmp83578)))
   R)))
# delete from session
(de delFromSes (K UnauthSes)
 (let? S (if UnauthSes *Session (or (loggedUser) *Session))
  (let Props (str (get S '.dat))
   (putl '*Tmp83578 Props)
   (put '*Tmp83578 K NIL)
   (put!> S '.dat (str (getl '*Tmp83578))))))

(de redirToLogin ()
 (redirect (mkap *U_LOGIN)))

(de _menu () (menu (loggedUserNm)))

# (let (E .. V .. (prg))
(de letev (Var . Prg)
  (let (V Var E (get '*EdErr V))
    (for X Prg (eval X))))
(noLint 'letev 'E)

(setq *MAINF "MORE APP INFO")
(setq *LAINF "LESS APP INFO")

# add likes by Users to Thing, and if successful run Fn
(de addLikes(Thing Users Fn)
 (let UsrLst (uniq (append (get Thing '.li2) (>lst Users)))
  (when (not (mis> Thing '.li2 UsrLst))
   (put!> Thing '.li2 UsrLst)
   (when Fn (Fn)))))
# (trace 'addLikes)

# delete likes by Users to Thing, and if successful run Fn
(de delLikes(Thing Users Fn)
 (let UsrLst (diff (get Thing '.li2) (>lst Users))
  (when (not (mis> Thing '.li2 UsrLst))
   (put!> Thing '.li2 UsrLst)
   (when Fn (Fn)))))
# (trace 'delLikes)

(de likes? (User Thing)
 (member User (get Thing '.li2)))

# (trace 'createSession)
# (trace 'reqses)
# (trace 'loggedUser)
# (trace 'loggedUserNm)
# (trace 'dcreateSession)
# (trace 'dses)
# (trace 'saveToSes)
# (trace 'getFromSes)
# (trace 'delFromSes)
# (trace 'sessionLogin)
# (trace 'sesLogout)
# (trace 'getBrowserSession)
# (trace 'session)
# (trace 'curSesLogin)
# (trace 'cookie)
# (trace 'httpHead)
# (trace 'httpCookies)
# (trace '_menu)
# (trace 'html)

(lintfile)
