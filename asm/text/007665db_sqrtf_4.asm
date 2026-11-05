.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _sqrtf@4
.text segment byte public use32 'CODE'
_sqrtf@4:
fld dword ptr [esp + 4]
fsqrt
ret 4
.text ends
end
