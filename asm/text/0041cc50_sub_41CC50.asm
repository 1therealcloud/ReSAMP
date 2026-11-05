.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _sub_41CC50
.text segment byte public use32 'CODE'
_sub_41CC50:
fld dword ptr [ecx + 0Ch]
mov eax, dword ptr [esp + 4]
fcos
fld dword ptr [ecx + 0Ch]
fsin
mov dword ptr [eax + 8], 0
fchs
fstp dword ptr [eax]
fstp dword ptr [eax + 4]
ret 4
db 090h
.text ends
end
