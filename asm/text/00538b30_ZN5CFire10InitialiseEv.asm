.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _ZN5CFire10InitialiseEv
.text segment byte public use32 'CODE'
_ZN5CFire10InitialiseEv:
sub esp, 0Ch
db 0C7h,044h,024h,00h,00h,00h,00h,00h ; mov dword ptr [esp], 0
db 08Bh,054h,024h,00h ; mov edx, dword ptr [esp]
lea eax, [ecx + 4]
mov dword ptr [eax], edx
mov dword ptr [esp + 4], 0
mov edx, dword ptr [esp + 4]
mov dword ptr [eax + 4], edx
mov dword ptr [esp + 8], 0
mov edx, dword ptr [esp + 8]
mov dword ptr [eax + 8], edx
mov dl, byte ptr [ecx]
xor eax, eax
and dl, 0F4h
or dl, 014h
mov word ptr [ecx + 2], 1
mov dword ptr [ecx + 018h], eax
mov dword ptr [ecx + 010h], eax
mov dword ptr [ecx + 014h], eax
mov dword ptr [ecx + 01Ch], 03F800000h
mov byte ptr [ecx], dl
mov dword ptr [ecx + 024h], eax
mov byte ptr [ecx + 020h], 064h
mov byte ptr [ecx + 021h], 03Ch
add esp, 0Ch
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
