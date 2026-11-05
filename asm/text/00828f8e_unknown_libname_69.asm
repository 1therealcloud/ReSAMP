.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public unknown_libname_69
public loc_828f99
.text segment byte public use32 'CODE'
unknown_libname_69:
cmp word ptr [esp], 027Fh
je short loc_828f99
fldcw word ptr [esp]
loc_828f99:
pop edx
ret
.text ends
end
