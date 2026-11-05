.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern __ftol2:near
public _sub_6D0A80
.text segment byte public use32 'CODE'
_sub_6D0A80:
fld dword ptr [ecx + 04B0h]
call near ptr __ftol2
and eax, 0Fh
ret
db 090h
.text ends
end
