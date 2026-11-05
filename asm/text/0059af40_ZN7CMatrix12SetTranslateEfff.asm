.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _ZN7CMatrix12SetTranslateEfff
.text segment byte public use32 'CODE'
_ZN7CMatrix12SetTranslateEfff:
xor eax, eax
mov edx, 03F800000h
mov dword ptr [ecx + 4], eax
mov dword ptr [ecx + 8], eax
mov dword ptr [ecx + 010h], eax
mov dword ptr [ecx + 018h], eax
mov dword ptr [ecx + 020h], eax
mov dword ptr [ecx + 024h], eax
mov eax, dword ptr [esp + 4]
mov dword ptr [ecx], edx
mov dword ptr [ecx + 014h], edx
mov dword ptr [ecx + 028h], edx
mov edx, dword ptr [esp + 8]
mov dword ptr [ecx + 030h], eax
mov eax, dword ptr [esp + 0Ch]
mov dword ptr [ecx + 034h], edx
mov dword ptr [ecx + 038h], eax
ret 0Ch
db 090h,090h,090h,090h,090h,090h,090h
.text ends
end
