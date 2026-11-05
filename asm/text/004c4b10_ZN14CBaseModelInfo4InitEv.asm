.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _ZN14CBaseModelInfo4InitEv
.text segment byte public use32 'CODE'
_ZN14CBaseModelInfo4InitEv:
xor eax, eax
or edx, 0FFFFFFFFh
mov word ptr [ecx + 8], ax
mov word ptr [ecx + 0Ah], dx
mov dword ptr [ecx + 014h], eax
mov word ptr [ecx + 0Eh], dx
mov byte ptr [ecx + 0Dh], al
mov word ptr [ecx + 010h], dx
mov dword ptr [ecx + 018h], 044FA0000h
mov dword ptr [ecx + 01Ch], eax
mov word ptr [ecx + 012h], 0C0h
ret
db 090h,090h,090h,090h
.text ends
end
