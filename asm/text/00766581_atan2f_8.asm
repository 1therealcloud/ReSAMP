.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _atan2f@8
.text segment byte public use32 'CODE'
_atan2f@8:
fld dword ptr [esp + 4]
fld dword ptr [esp + 8]
fpatan
ret 8
.text ends
end
