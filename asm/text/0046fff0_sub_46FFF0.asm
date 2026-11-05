.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern __CIpow:near
public _sub_46FFF0
.text segment byte public use32 'CODE'
_sub_46FFF0:
fld dword ptr [esp + 4]
fld dword ptr [esp + 8]
call near ptr __CIpow
ret
db 090h,090h
.text ends
end
