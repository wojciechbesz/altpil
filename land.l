(load "u.l")
(pool "my.db")
(load "er.l")
(reqses)
(setq *JS NIL)

(de runme () (vi 'hello.l))

(de button1 (Val Nm)
 (<but> (list (c "cwhi- fcs- h12- md:w32- brsm- w100%"
               "flexcenter- bggre7- h:bgbla- f:bgbla-")
               (cons "name" Nm)) Val))

(de card (ImgSrc Header Mid Nm Css)
 (<div> (c "Card_ w42rem- lg:w28rem- xxl:w16rem-" Css)
  (<h2> "sr-" Nm)
  (<an> (href "/")
   (let *Style "brt1-" (<img> ImgSrc "A rectangle")))
  (<div> (c "bgtea7- p4- Fcr_ rel- brb1- h64- lh1.25- cgra2-")
   (<p> (c "fsxl- cwhi- pb3-") Header)
   (<div> "LineClamp3_" (htPrin Mid)
    (let
     (Arrow '(<div> (c "RightArWh_ ib- w3- h3- ml2-"))
      Link '((X)(<an> NIL X (eval Arrow))))
     (<div> (c "abs- bottom0- mb4-")
      (<div> NIL (Link "Read More"))
      (<div> NIL (Link "Tsunami alternatives"))))))))

(de newsSec ()
 (let (white '((X) (<span> "cwhi-" (prin " " X " "))))
  (t "main" "bgtea8- py4- md:py6-"
   (<h1> "sr-" "News") 
   (<div> (c *Wam)
    (<p> "fs4xl- ctea2- Fcr_"
     "89,781" (white "apps")
     "762,826" (white "likes") "723,528"
     (white "opinions about alternatives."))
    (<p> "fslg- cwhi- mb10-"
     "Reviews, comments and recommendations.")
    (<div> (c "flex- flexw- xxl:flex- xxl:flexnw- xxl:spacex10-")
     (card
      "/imgs/fx/2787e2bc.jpg"
      (pack "Google has released its enterprise network vulnerability "
       "scanner as open source via GitHub")
      (list '(<span> '(title . "7/13/2020 9:43:36 PM") "Yesterday")
       (pack
        "· In a pro-IT specialist move, Google has decided to make its "
        "enterprise security scanning software available for free as open "
        "source software via GitHub. The vulnerability scanner, named "
        "https://alternativeto.net/software/tsunami/, targets enterprise ")
       "class networks with anywhere from thousands...")
      "card 1")
     (card
      "/imgs/fx/7e188cd2.jpg"
      "iOS 14 will allow users to disable app-by-app ad tracking"
      (list '(<span> '(title . "7/12/2020 1:09:33 PM") "3 days ago")
       (pack
        " · At Apple's annual Worldwide Developers Conference, iOS 14 was "
        "announced alongside a slew of new features and updates for "
        "the company's most used operating system. As usual, one of "
        "the most emphasized areas in the update was privacy. "
        "https://alternativeto.net/software/ios/ users that update to..."))
      "card 2" "mt16- lg:mt0- lg:ml8-")
     (card
      "/imgs/fx/364823bb.jpeg"
      "Microsoft Edge now includes a Translator, old extension cannot be installed"
      (list '(<span> '(title . "7/9/2020 12:15:01 AM") "6 days ago")
       (pack
        " · Users of preinstalled web browsers on Windows 10 will no "
        "longer need to go out of their way to access text and web "
        "page translation. Microsoft has now integrated its "
        "Translator service into its recently rebuilt Edge web "
        "browser. Just as Google has a built-in translator for "
        "its flagship Chrome..."))
      "card 2" "mt16- lg:mt8- xxl:mt0-")
     (let p '((Href Nm) (<li> "bb- bgra5-" (<href> Nm Href)))
      (<div> (c "w64- flex- flexcol- jcsb- hid- xxl:block-")
       (<h2> (c "sr-") "other news")
       (<ul> (c "fssm- cwhi- rel- ofh-")
        (p "/software/xfce"
         (pack "Bug in the latest version of Brave causes \"Top Sites\" "
          "on home page to not clear with history"))
        (p "/software/brave"
         (pack "Discord is now branding itself as a general, "
          "non-gaming voice and video chat service"))
        (p "/software/brave"
         (pack "Newest version of Windows 10 removes update "
          "deferral options in settings"))
        (p "/software/brave"
         (pack "eM Client 8 now available, featuring a complete redesign, "
          "multi-instance support, and more"))
        (p "/software/brave"
         (pack  "The HEY email service has triggered "
          "important change in Apple's App Store policy"))
        (<div>
         "abs- w100%- h20- bottom0- left0- penone- CardGrad_"))
       (button1 "News archive" "news-archive") )))))))

(de popAppsSec (Header Articles LinkTex LinkHref)
 (let (Article
       '((ThNm ImgSrc ThHref Alt)
         (<li> NIL
          (<article> "flex-"
           (<div> "w1/6- mdd:wunset-"
            (let *Style "w10- h10-" (<img> ImgSrc Alt)))
           (<div> "w5/6- mdd:wunset- mdd:ml4-"
            (<h2> NIL
             (<an> (list "fsxl- Fcb_ lh1.25- cgre6- h:cgre8-"
                    (cons 'href ThHref)) ThNm))
            (<div> "fssm- cgra7-"
             "Commercial | 209 alternatives | 2023 likes")))))
       Items
       '(<ul> (c "grid- gridcols1- mdd:gridcols2- xxl:gridcols3- gap6-
           mdd:gap4-")
         (mapc '((X) (apply Article X)) Articles)))
  (<section> (c *Wam "my16-")
   (<h1> "mb4-"
    (<an> (list "block fs3xl- Fcb_ cgra9-"
           (cons 'href LinkHref)) Header))
   (eval Items)
   (botLink LinkHref LinkTex "RightArGr_" "cgre7- h:cgre9-"))))

(de popularApps ()
 (popAppsSec 
  "People are searching for alternatives to..."
  '(("Adobe Photoshop" "/imgs/fx/ap_170594.png"
      "https://alternativeto.net/software/adobe-photoshop/" "alt 1")
    ("Adobe Illustrator" "/imgs/fx/ai_170595.png"
     "https://alternativeto.net/software/adobe-photoshop/" "alt 1")
    ("Adobe Illustrator" "/imgs/fx/ai_170595.png"
     "https://alternativeto.net/software/adobe-photoshop/" "alt 1")
    ("Adobe Illustrator" "/imgs/fx/ai_170595.png"
     "https://alternativeto.net/software/adobe-photoshop/" "alt 1")
    ("Adobe Illustrator" "/imgs/fx/ai_170595.png"
     "https://alternativeto.net/software/adobe-photoshop/" "alt 1")
    ("Adobe Illustrator" "/imgs/fx/ai_170595.png"
     "https://alternativeto.net/software/adobe-photoshop/" "alt 1"))
  "Browse 'People are searching for alternatives to...'"
  "https://alternativeto.net/list/53/search-top-list")
 (popAppsSec
  "Most Viewed Apps and Software"
  '(("Adobe Photoshop" "/imgs/fx/ap_170594.png"
      "https://alternativeto.net/software/adobe-photoshop/" "alt 1")
    ("Adobe Illustrator" "/imgs/fx/ai_170595.png"
     "https://alternativeto.net/software/adobe-photoshop/" "alt 1")
    ("Adobe Illustrator" "/imgs/fx/ai_170595.png"
     "https://alternativeto.net/software/adobe-photoshop/" "alt 1")
    ("Adobe Illustrator" "/imgs/fx/ai_170595.png"
     "https://alternativeto.net/software/adobe-photoshop/" "alt 1")
    ("Adobe Illustrator" "/imgs/fx/ai_170595.png"
     "https://alternativeto.net/software/adobe-photoshop/" "alt 1")
    ("Adobe Illustrator" "/imgs/fx/ai_170595.png"
     "https://alternativeto.net/software/adobe-photoshop/" "alt 1"))
  "Browse 'Most Viewed Apps and Software'"
  "https://alternativeto.net/platform/all/?sort=views")
 (popAppsSec
  "Recently discontinued apps"
  '(("Adobe Photoshop" "/imgs/fx/ap_170594.png"
      "https://alternativeto.net/software/adobe-photoshop/" "alt 1")
    ("Adobe Illustrator" "/imgs/fx/ai_170595.png"
     "https://alternativeto.net/software/adobe-photoshop/" "alt 1")
    ("Adobe Illustrator" "/imgs/fx/ai_170595.png"
     "https://alternativeto.net/software/adobe-photoshop/" "alt 1")
    ("Adobe Illustrator" "/imgs/fx/ai_170595.png"
     "https://alternativeto.net/software/adobe-photoshop/" "alt 1")
    ("Adobe Illustrator" "/imgs/fx/ai_170595.png"
     "https://alternativeto.net/software/adobe-photoshop/" "alt 1")
    ("Adobe Illustrator" "/imgs/fx/ai_170595.png"
     "https://alternativeto.net/software/adobe-photoshop/" "alt 1"))
  "Browse 'Recently discontinued apps'"
  "https://alternativeto.net/list/53/search-top-list"))

# Top Contributors, RecentActivities, Recent Comments
(de threeCols ()
 (<div> "TopCon_ bgtea9- py8-" # contributors
  (<div> (c "mdd:flex- mdd:spacex16-" *Wam)
   (<section> "TopCon_ mdd:w1/3- cwhi-"
    (<h1> "fs3xl- Fcb_" "Top Contributors")
    (<ul> NIL
     (for U (getFirst 3 '+Usr)
      (with U
       (<li> "flex- m2-"
        (avatar (: .ava) (: .avb) (: .avu) (: .nm))
        (<div> "ml4- mr2-"
         (<h2> "Fcb_ fsxl- " (prin (: .nm)))
         (<div> "fssm-" "Earned 123 points"))))))
    (botLink "https://gnu.org" "View active users"
     "RightArWh_" "cgra4- h:cwhi-"))
   (recentActivities 4 "Recent Activities" T NIL T "mdd:w1/3-")
   (<section> "RecCom_ mdd:w1/3- cwhi-" # comments
    (<h1> "fs3xl- Fcb_" "Recent Comments")
    (<ul> "spacey6- mt3-"
     (for C
      (l (l (pack "I can finally paste photos but it just needs more colors "
             "and it should stop restarting the drawing ") "Guest" "Aggie.io")
       '("Cannot Imagine my life without YouTube, I use it almost everyday."
         "prchauhan558" "YouTube")
       '("The One Name in Raster Photo Editing I always count on. :D"
         "prchauhan558" "Adobe Photoshop"))
      (<li> NIL
       (<div> "cgra4- lh1.375-" (prin (fir C)))
       (<div> "flex- fssm- lh1.25- mt1-"
        (<div> "ib- ChatIcon_ w4- mr2-")
        (prin (sec C) " on " (thir C)) ))))))))

(de crewPics ()
 (<section> (c *Wam "my8-")
  (<h1> "fs3xl- mb4- Fcb_ cgra9-" "Crew Pics")
  (<ul> NIL
   (<li> NIL "Simple Login")
   (<li> NIL "SEMrush")
   (<li> NIL "OpenDrop")
   (<li> NIL "Gitako")
   (<li> NIL "Wordfence")
   (<li> NIL "..."))))

(setq d (makeDisney "cgra1-"))
(de footer ()
  (t "footer" "bgtea9- py10-"
    (<h1> "sr- bgwhi-" "Footer")
    (<div> (c "fssm- cgra4- md:flex- jcsa-" *Wam)
      (<section> "md:w4/6-"
        (<h2> "sr-" "Bio")
        (<an> (href "/")
          (let *Style "w1/2- mb4-" (<img> "/imgs/fx/site-logo.svg" "LOGO")))
        (<p> "mb4-" "AlternativeTo is a free service that helps you
          find better alternatives to the products you love and hate.")
        (<p> "mb4-" "The site is made by " (d "Ola") " and "
          (d "Markus")
          " in Sweden, with a lot of help from our friends and colleagues in Italy,
          Finland, USA, Colombia, Philippines, France and contributors from all over
          the world. That's right, all the lists of alternatives are crowd-sourced,
          and that's what makes the data powerful and relevant.")
        (<p> "mb4-" "Feel free to send us your questions and feedback on "
          (d "hello@alternativeto.net") ", in our "
          (d "discussion forums") ", in our " (d "Discord")
          " channel or tweet us at " (d "@AlternativeTo")))
      (t "nav" "md:ml16 md:w2/6-"
        (<h2> "Fcb_ cwhi- mb4-" "MENU")
        (let Row '((H C) (<li> "bgra6- py2- cgra4- h:cgra2-"
              (<href> C H)))
          (<ul> "dividey- dividegra4-"
            (Row (mkap *U_NEWAPP) "Add new application")
            (Row "/items/new/page2" "Frequently Asked Questions")
            (Row "/items/new/page3" "AlternativeTo Blog")
            (Row "/items/new/page4" "Privacy Policy")
            (Row "/items/new/page5" "Cookie Policy"))))
      )))

(html 0 '("m.css")
  (_menu)
  (bigLogoSec)
  (newsSec)
  (popularApps)
  (threeCols)
  (crewPics)
  (footer)
  (js "js/util.js")
  (js "js/menu.js"))

(lintfile)
