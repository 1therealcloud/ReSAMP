.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _ZN14CDamageManager17ResetDamageStatusEv
.text segment byte public use32 'CODE'
_ZN14CDamageManager17ResetDamageStatusEv:
xor eax, eax
mov byte ptr [ecx + 4], al
mov dword ptr [ecx + 5], eax
xor edx, edx
mov dword ptr [ecx + 9], edx
mov word ptr [ecx + 0Dh], dx
mov dword ptr [ecx + 010h], eax
mov dword ptr [ecx + 014h], eax
ret
db 090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
