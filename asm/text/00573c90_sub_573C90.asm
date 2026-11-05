.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _sub_573C90
.text segment byte public use32 'CODE'
_sub_573C90:
fld dword ptr [ecx + 06Ch]
mov eax, dword ptr [esp + 4]
fsub dword ptr [ecx + 064h]
mov edx, dword ptr [esp + 8]
fstp dword ptr [eax]
fld dword ptr [ecx + 064h]
mov eax, dword ptr [esp + 0Ch]
fadd dword ptr [ecx + 06Ch]
fstp dword ptr [edx]
fld dword ptr [ecx + 068h]
fsub dword ptr [ecx + 064h]
fstp dword ptr [eax]
fld dword ptr [ecx + 064h]
fadd dword ptr [ecx + 068h]
mov ecx, dword ptr [esp + 010h]
fstp dword ptr [ecx]
ret 010h
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
