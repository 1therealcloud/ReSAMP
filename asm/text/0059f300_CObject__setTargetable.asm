.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public CObject__setTargetable
.text segment byte public use32 'CODE'
CObject__setTargetable:
movzx eax, byte ptr [esp + 4]
mov edx, dword ptr [ecx + 0140h]
shl eax, 9
xor eax, edx
and eax, 0200h
xor edx, eax
mov dword ptr [ecx + 0140h], edx
ret 4
.text ends
end
