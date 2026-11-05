.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _fabsf@4
.text segment byte public use32 'CODE'
_fabsf@4:
fld dword ptr [esp + 4]
fabs
ret 4
.text ends
end
