(o *tmpdir)

# most recent file in *Tmp dir
(setq F0 (car (dir *Tmp)))
(setq Ext (stem F0 "."))
(setq F (pack *Tmp F0))

(let (P (mkp (pwd) *IMGDIRTMP *tmpdir "logo.png")
      (Width Height) (in (list 'identify "-ping" "-format" "%w %h" F)
        (make (link (read)) (link (read)))))
 (when (and
        *tmpdir
        (not (info P)) # logo.png should not exist
        Width Height # make sure it is image
       )
  (call 'install "-D" F P)
  (when (or (> Width 512) (> Height 512))
   (call 'convert P "-thumbnail" "64x64\^"
    "-gravity" "center" "-extent" "64x64" "-unsharp" "0x.5" P))
  (prinl "HTTP/1.1 204 OK")))

(lintfile)
