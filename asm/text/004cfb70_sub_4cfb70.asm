.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public sub_4cfb70
.text segment byte public use32 'CODE'
sub_4cfb70:
xor eax, eax
mov dword ptr [ecx + 014h], eax
mov dword ptr [ecx + 010h], eax
mov dword ptr [ecx + 0Ch], eax
or eax, 0FFFFFFFFh
mov word ptr [ecx + 0Ah], ax
mov word ptr [ecx + 8], ax
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
