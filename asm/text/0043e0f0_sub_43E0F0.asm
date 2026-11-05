.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _sub_43E0F0
.text segment byte public use32 'CODE'
_sub_43E0F0:
mov eax, dword ptr [esp + 8]
fld dword ptr [eax + 4]
mov ecx, dword ptr [esp + 0Ch]
fsub dword ptr [ecx + 4]
fld dword ptr [eax]
mov eax, dword ptr [esp + 4]
fsub dword ptr [ecx]
fstp dword ptr [eax]
fstp dword ptr [eax + 4]
ret
db 090h,090h,090h,090h
.text ends
end
