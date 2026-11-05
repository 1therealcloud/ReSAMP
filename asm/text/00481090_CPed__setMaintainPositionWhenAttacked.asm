.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public CPed__setMaintainPositionWhenAttacked
.text segment byte public use32 'CODE'
CPed__setMaintainPositionWhenAttacked:
movzx eax, byte ptr [esp + 4]
mov edx, dword ptr [ecx + 046Ch]
shl eax, 015h
xor eax, edx
and eax, 0200000h
xor edx, eax
mov dword ptr [ecx + 046Ch], edx
ret 4
.text ends
end
