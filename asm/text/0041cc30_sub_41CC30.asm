.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _sub_41CC30
.text segment byte public use32 'CODE'
_sub_41CC30:
fld dword ptr [ecx + 0Ch]
mov eax, dword ptr [esp + 4]
fsin
fld dword ptr [ecx + 0Ch]
fcos
mov dword ptr [eax + 8], 0
fstp dword ptr [eax]
fstp dword ptr [eax + 4]
ret 4
db 090h,090h,090h
.text ends
end
