.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN9CPathFind22FindNodeClosestToCoorsE7CVectorhfbbbbb:near
public sub_450560
public loc_4505d7
.text segment byte public use32 'CODE'
sub_450560:
sub esp, 0Ch
mov eax, dword ptr [esp + 010h]
mov edx, dword ptr [esp + 018h]
push esi
push 0
push 0
push 0
push 0
push 0
push 0497423FEh
mov esi, ecx
mov ecx, dword ptr [esp + 030h]
push 0
mov dword ptr [esp + 020h], eax
mov dword ptr [esp + 024h], ecx
mov ecx, dword ptr [esp + 020h]
sub esp, 0Ch
mov dword ptr [esp + 034h], edx
mov edx, dword ptr [esp + 030h]
mov eax, esp
mov dword ptr [eax], ecx
mov ecx, dword ptr [esp + 034h]
mov dword ptr [eax + 4], edx
lea edx, [esp + 03Ch]
mov dword ptr [eax + 8], ecx
push edx
mov ecx, esi
call near ptr _ZN9CPathFind22FindNodeClosestToCoorsE7CVectorhfbbbbb
mov eax, dword ptr [esp + 014h]
cmp ax, -1
je short loc_4505d7
movzx ecx, word ptr [esp + 016h]
imul ecx, ecx, 01Ch
movzx eax, ax
mov edx, dword ptr [esi + eax*4 + 0804h]
lea eax, [ecx + edx*1 + 019h]
or byte ptr [eax], 4
loc_4505d7:
pop esi
add esp, 0Ch
ret 0Ch
db 090h,090h
.text ends
end
