.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern loc_6925a0:near
extern loc_6925b0:near
public _ZN15CTaskSimpleDuck16DeleteDuckAnimCBEP21CAnimBlendAssociationPv
public loc_69257c
public loc_69258e
public loc_692591
public loc_692599
.text segment byte public use32 'CODE'
_ZN15CTaskSimpleDuck16DeleteDuckAnimCBEP21CAnimBlendAssociationPv:
mov eax, dword ptr [esp + 8]
xor edx, edx
cmp eax, edx
db 074h,043h ; je 0x69259d
mov ecx, dword ptr [esp + 4]
cmp ecx, edx
db 074h,03Bh ; je 0x69259d
movsx ecx, word ptr [ecx + 02Ch]
add ecx, -037h
cmp ecx, 056h
db 077h,02Fh ; ja 0x69259d
movzx ecx, byte ptr [ecx + loc_6925b0]
jmp dword ptr [ecx*4 + loc_6925a0]
loc_69257c:
cmp dword ptr [eax + 014h], edx
mov dword ptr [eax + 010h], edx
je short loc_692599
cmp byte ptr [eax + 019h], dl
db 075h,014h ; jne 0x69259d
mov byte ptr [eax + 018h], 1
ret
loc_69258e:
mov dword ptr [eax + 01Ch], edx
loc_692591:
cmp byte ptr [eax + 019h], dl
mov dword ptr [eax + 014h], edx
db 074h,04h ; je 0x69259d
loc_692599:
mov byte ptr [eax + 018h], 1
.text ends
end
