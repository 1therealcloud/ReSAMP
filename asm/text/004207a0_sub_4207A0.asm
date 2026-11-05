.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern __CIasin:near
public _sub_4207A0
.text segment byte public use32 'CODE'
_sub_4207A0:
fld dword ptr [esp + 4]
call near ptr __CIasin
ret
db 090h,090h,090h,090h,090h,090h
.text ends
end
