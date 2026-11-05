.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public sub_4e3350
.text segment byte public use32 'CODE'
sub_4e3350:
xor eax, eax
or edx, 0FFFFFFFFh
mov word ptr [ecx], ax
mov dword ptr [ecx + 4], eax
mov dword ptr [ecx + 8], eax
mov word ptr [ecx + 0Ch], dx
mov word ptr [ecx + 0Eh], dx
mov dword ptr [ecx + 010h], eax
mov word ptr [ecx + 014h], dx
mov word ptr [ecx + 016h], dx
mov byte ptr [ecx + 019h], al
mov byte ptr [ecx + 01Ah], al
mov byte ptr [ecx + 018h], al
ret
db 090h,090h,090h,090h,090h
.text ends
end
