.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _ZN13CQuadTreeNodeC2ERK5CRecti
.text segment byte public use32 'CODE'
_ZN13CQuadTreeNodeC2ERK5CRecti:
mov eax, ecx
mov ecx, dword ptr [esp + 4]
push esi
mov esi, dword ptr [ecx]
mov edx, eax
mov dword ptr [edx], esi
mov esi, dword ptr [ecx + 4]
mov dword ptr [edx + 4], esi
mov esi, dword ptr [ecx + 8]
mov dword ptr [edx + 8], esi
mov ecx, dword ptr [ecx + 0Ch]
mov dword ptr [edx + 0Ch], ecx
mov edx, dword ptr [esp + 0Ch]
mov dword ptr [eax + 010h], 0
mov dword ptr [eax + 024h], edx
xor ecx, ecx
mov dword ptr [eax + 014h], ecx
mov dword ptr [eax + 018h], ecx
mov dword ptr [eax + 01Ch], ecx
mov dword ptr [eax + 020h], ecx
pop esi
ret 8
db 090h
.text ends
end
