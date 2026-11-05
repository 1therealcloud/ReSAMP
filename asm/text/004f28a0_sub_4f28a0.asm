.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public sub_4f28a0
.text segment byte public use32 'CODE'
sub_4f28a0:
mov ax, word ptr [esp + 4]
mov dx, word ptr [esp + 8]
mov word ptr [ecx + 07Ch], ax
mov ax, word ptr [esp + 0Ch]
mov word ptr [ecx + 080h], ax
mov ax, word ptr [esp + 014h]
mov word ptr [ecx + 08Eh], ax
mov eax, 0FFFFFFFFh
mov word ptr [ecx + 07Eh], dx
mov edx, dword ptr [esp + 010h]
mov word ptr [ecx + 08Ah], ax
mov word ptr [ecx + 08Ch], ax
xor eax, eax
mov dword ptr [ecx + 084h], edx
mov dx, word ptr [esp + 018h]
mov dword ptr [ecx + 0A0h], eax
mov dword ptr [ecx + 0A4h], eax
mov ax, word ptr [esp + 01Ch]
mov word ptr [ecx + 090h], dx
mov edx, 1
mov word ptr [ecx + 09Ah], ax
mov ax, word ptr [esp + 020h]
mov byte ptr [ecx + 098h], dl
mov word ptr [ecx + 09Ch], ax
mov word ptr [ecx + 088h], dx
ret 020h
db 090h,090h
.text ends
end
