# (o *tmpdir)

# most recent file in *Tmp dir
(setq F0 (car (dir *Tmp)))
(o F0)
(setq Ext (pack (stem (chop F0) ".")))
(setq F (pack *Tmp F0))

(let (N (pack (randStr 10) (pack "." Ext))
      P (mkp (pwd) *IMGDIRTMP *tmpdir N))
 (when (and P (call 'identify F) *tmpdir)
  (call 'install "-D" F P)
  (call 'convert "-define" "jpeg:size=500x180" P "-thumbnail" "120x120\^"
   "-gravity" "center" "-extent" "120x120" "-unsharp" "0x.5" (pack P "_thumb.png"))
  (prinl "HTTP/1.1 200 OK")
  (prinl (pack "Content-Length: " (length (chop N))))
  (prinl "Content-Type: text/html")
  (prinl) # newline
  (prinl N)))

(lintfile)
