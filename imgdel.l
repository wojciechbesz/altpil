(o *tmpdir *img)

(when (and *tmpdir *img)
 (let (Dir (mkp *IMGDIRTMP *tmpdir)
       Img (mkp Dir *img))
  (when (call 'identify Img)
   (call 'rm Img)
   (unless (= *img "logo.png") (call 'rm (pack Img "_thumb.png")))
   (delImgInOrderLst Dir *img)
   (prinl "HTTP/1.1 204 OK"))))

(lintfile)
