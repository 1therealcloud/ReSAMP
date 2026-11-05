.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _sub_6E5380
.text segment byte public use32 'CODE'
_sub_6E5380:
xor eax, eax
mov dword ptr [ecx], eax
mov dword ptr [ecx + 4], 03F800000h
mov dword ptr [ecx + 8], eax
mov byte ptr [ecx + 0Dh], al
mov byte ptr [ecx + 0Ch], al
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
