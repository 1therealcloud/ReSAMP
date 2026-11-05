.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _sub_43A6F0
.text segment byte public use32 'CODE'
_sub_43A6F0:
xor eax, eax
or edx, 0FFFFFFFFh
mov byte ptr [ecx], al
mov word ptr [ecx + 0Ah], dx
mov word ptr [ecx + 8], dx
mov dword ptr [ecx + 010h], eax
mov dword ptr [ecx + 014h], eax
mov dword ptr [ecx + 0Ch], eax
ret
db 090h,090h,090h,090h,090h,090h,090h
.text ends
end
