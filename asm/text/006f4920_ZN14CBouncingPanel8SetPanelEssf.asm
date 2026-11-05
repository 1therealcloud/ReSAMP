.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _ZN14CBouncingPanel8SetPanelEssf
.text segment byte public use32 'CODE'
_ZN14CBouncingPanel8SetPanelEssf:
sub esp, 0Ch
mov ax, word ptr [esp + 010h]
mov dx, word ptr [esp + 014h]
mov word ptr [ecx], ax
mov eax, dword ptr [esp + 018h]
mov word ptr [ecx + 2], dx
mov dword ptr [ecx + 4], eax
lea edx, [ecx + 8]
db 0C7h,044h,024h,00h,00h,00h,00h,00h ; mov dword ptr [esp], 0
db 08Bh,044h,024h,00h ; mov eax, dword ptr [esp]
mov dword ptr [edx], eax
mov dword ptr [esp + 4], 0
mov eax, dword ptr [esp + 4]
mov dword ptr [edx + 4], eax
mov dword ptr [esp + 8], 0
mov eax, dword ptr [esp + 8]
mov dword ptr [edx + 8], eax
db 0C7h,044h,024h,00h,00h,00h,00h,00h ; mov dword ptr [esp], 0
db 08Bh,054h,024h,00h ; mov edx, dword ptr [esp]
add ecx, 014h
mov dword ptr [ecx], edx
mov dword ptr [esp + 4], 0
mov eax, dword ptr [esp + 4]
mov dword ptr [esp + 8], 0
mov edx, dword ptr [esp + 8]
mov dword ptr [ecx + 4], eax
mov dword ptr [ecx + 8], edx
add esp, 0Ch
ret 0Ch
db 090h
.text ends
end
