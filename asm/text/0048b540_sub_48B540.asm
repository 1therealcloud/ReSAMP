.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _sub_48B540
.text segment byte public use32 'CODE'
_sub_48B540:
movzx eax, byte ptr [esp + 4]
mov edx, dword ptr [ecx + 040h]
shl eax, 01Ch
xor eax, edx
and eax, 010000000h
xor edx, eax
mov dword ptr [ecx + 040h], edx
ret 4
db 090h,090h,090h,090h,090h,090h
.text ends
end
