# (o *tmpdir *order)

(when 
 (writeImgOrder (imgDirTmp *tmpdir) *order)
 (prinl "HTTP/1.1 204 OK"))

(lintfile)
