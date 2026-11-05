.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unknown_libname_63:near
public unknown_libname_70
public loc_828fc0
public loc_828fc3
.text segment byte public use32 'CODE'
unknown_libname_70:
mov ax, word ptr [esp]
cmp ax, 027Fh
je short loc_828fc3
and ax, 020h
je short loc_828fc0
wait
fnstsw ax
and ax, 020h
je short loc_828fc0
mov eax, 8
call near ptr unknown_libname_63
pop edx
ret
loc_828fc0:
fldcw word ptr [esp]
loc_828fc3:
pop edx
ret
.text ends
end
