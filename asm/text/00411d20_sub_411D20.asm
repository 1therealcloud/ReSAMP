.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _sub_411D20
.text segment byte public use32 'CODE'
_sub_411D20:
movzx eax, byte ptr [esp + 4]
mov edx, dword ptr [ecx + 01Ch]
shl eax, 7
xor eax, edx
and eax, 080h
xor edx, eax
mov dword ptr [ecx + 01Ch], edx
ret 4
db 090h,090h,090h,090h,090h,090h
.text ends
end
