.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern __CIacos:near
public _sub_48DE50
.text segment byte public use32 'CODE'
_sub_48DE50:
fld dword ptr [esp + 4]
call near ptr __CIacos
ret
db 090h,090h,090h,090h,090h,090h
.text ends
end
