import sys,zipfile,pathlib
src,conf,out=map(pathlib.Path,sys.argv[1:])
with zipfile.ZipFile(out,'w',zipfile.ZIP_DEFLATED,compresslevel=9) as z:
    z.write(conf,'.jsdos/dosbox.conf')
    for f in sorted(src.iterdir()):
        if f.is_file(): z.write(f,f.name)
