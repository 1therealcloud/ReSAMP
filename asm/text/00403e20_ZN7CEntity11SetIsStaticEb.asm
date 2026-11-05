.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _ZN7CEntity11SetIsStaticEb
.text segment byte public use32 'CODE'
_ZN7CEntity11SetIsStaticEb:
movzx eax, byte ptr [esp + 4]
mov edx, dword ptr [ecx + 01Ch]
shl eax, 2
xor eax, edx
and eax, 4
xor edx, eax
mov dword ptr [ecx + 01Ch], edx
ret 4
db 090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
