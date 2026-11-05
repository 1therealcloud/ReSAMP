.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _sub_542040
.text segment byte public use32 'CODE'
_sub_542040:
movzx eax, byte ptr [esp + 4]
mov edx, dword ptr [ecx + 01Ch]
shl eax, 0Ch
xor eax, edx
and eax, 01000h
xor edx, eax
mov dword ptr [ecx + 01Ch], edx
ret 4
db 090h,090h,090h,090h,090h,090h
.text ends
end
