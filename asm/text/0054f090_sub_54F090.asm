.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _sub_54F090
.text segment byte public use32 'CODE'
_sub_54F090:
mov eax, ecx
mov ecx, dword ptr [esp + 4]
fld dword ptr [ecx + 038h]
mov edx, dword ptr [ecx + 030h]
fld dword ptr [ecx + 034h]
mov dword ptr [eax], edx
fstp dword ptr [eax + 4]
fstp dword ptr [eax + 8]
fld dword ptr [ecx + 010h]
fchs
fld dword ptr [ecx + 014h]
fpatan
fstp dword ptr [eax + 0Ch]
ret 4
db 090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
