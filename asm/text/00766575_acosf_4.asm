.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern __CIacos:near
public _acosf@4
.text segment byte public use32 'CODE'
_acosf@4:
fld dword ptr [esp + 4]
call near ptr __CIacos
ret 4
.text ends
end
