.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public sub_4d6ca0
.text segment byte public use32 'CODE'
sub_4d6ca0:
xor eax, eax
or edx, 0FFFFFFFFh
mov dword ptr [ecx + 0Ch], edx
mov byte ptr [ecx], al
mov byte ptr [ecx + 1], al
mov dword ptr [ecx + 010h], edx
mov dword ptr [ecx + 014h], eax
mov byte ptr [ecx + 2], al
mov byte ptr [ecx + 3], dl
ret
db 090h,090h,090h,090h,090h,090h
.text ends
end
