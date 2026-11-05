.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _sub_4ABC00
.text segment byte public use32 'CODE'
_sub_4ABC00:
movzx eax, byte ptr [esp + 4]
mov edx, dword ptr [ecx + 046Ch]
shl eax, 1
xor eax, edx
and eax, 2
xor edx, eax
mov dword ptr [ecx + 046Ch], edx
ret 4
db 090h,090h,090h
.text ends
end
