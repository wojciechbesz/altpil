(class +Usr +Entity)
(rel .nr (+Key +Number))               # user number
(rel .nm (+String))                    # name
(rel .pas (+String))                   # password
(rel .ms (+Date))                      # member since
(rel .avu (+String))                   # avatar url
(rel .ava (+String))                   # avatar acronym
(rel .avb (+String))                   # avatar background
(rel .em (+Key +String))               # email
(rel .log (+String))                   # login
(rel .pro (+String))                   # provider
(rel .dat (+String))                   # logged-in user session data

# sessions
# person can open multiple browsers and access site, each browser will have own
# session with site. Once person has logged in in some session, he will be
# modifying logged-in session data
(class +Ses +Entity)
(rel .id (+Idx +String))               # session id
(rel .usr (+Ref +Link) NIL (+Usr))     # user
(rel .dat (+String))                   # session data of unlogged-in user
(rel .ts (+Ref +Bag) ((+Date)) ((+Time)))  # timestamp when session was created

# thing
(class +Th +Entity)
(rel .nr (+Key +Number))               # thing number
(rel .nm (+Idx +String))               # name
(rel .des (+String))                   # description
(rel .lik (+Ref +Number))              # likes
(rel .li2 (+Ref +List +Link) NIL (+Usr)) # likes
(rel .blu (+String))                   # blurb
(rel .dn (+String))                    # display name
(rel .gs (+Bool))                      # game series
(rel .os (+Bool))                      # open source
(rel .pri (+String))                   # pricing
(rel .pla (+Key +List +Link) NIL (+Pla)) # platforms
(rel .twi (+String))                   # twitter
(rel .fb (+String))                    # facebook
(rel .com (+String))                   # company/author
(rel .cu (+String))                    # company/author URL

# alternative
(class +Al +Entity)
(rel .nr (+Key +Number))               # alternative number
(rel .thi (+Ref +Link) NIL (+Th))      # thing
(rel .al (+Ref +Link) NIL (+Th))       # alternative (another thing)
(rel .ord (+Key +Number))              # order

# activity text
(class +At +Entity)
(rel .nr (+Key +Number))
(rel .des (+String))

# comment
(class +Com +Entity)
(rel .nr (+Key +Number))
(rel .tex (+String))

# user activity
(class +Ac +Entity)
(rel .nr (+Key +Number))
(rel .usr (+Ref +Link) NIL (+Usr))     # user
(rel .at (+Ref +Link) NIL (+At))       # activity text
(rel .wih (+Ref +Date))                # when it happened
(rel .thi (+Ref +Link) NIL (+Th))      # thing
(rel .th2 (+Ref +Link) NIL (+Th))      # thing 2
(rel .xxn (+String))                   # xxx name
(rel .xxl (+String))                   # xxx link
(rel .com (+Number))                   # comment

# opinion
(class +Opi +Entity)
(rel .nr (+Key +Number))
(rel .al (+Ref +Link) NIL (+Al))       # alternative
(rel .tex (+String))                   # text

# thing thumbnail
(class +Tt +Entity)
(rel .nr (+Key +Number))
(rel .thi (+Ref +Link) NIL (+Th))      # thing
(rel .src (+String))                   # source

# custom list
(class +Cl +Entity)
(rel .nr (+Key +Number))
(rel .thi (+Ref +Link) NIL (+Th))      # thing
(rel .nm (+String))                    # name
(rel .img (+String))                   # header img url
(rel .des (+String))                   # description
(rel .na (+String))                    # number of apps
(rel .url (+String))                   # url to custom list

# platform
(class +Pla +Entity)
(rel .nr (+Key +Number))
(rel .nm (+Key +String))               # name
