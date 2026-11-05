.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN9CPathFind30CountNeighboursToBeSwitchedOffEP9CPathNode:near
public _ZN9CPathFind26SwitchOffNodeAndNeighboursEP9CPathNodePS1_S2_bb
public loc_452184
public loc_452198
public loc_4521b0
public loc_4521d0
public loc_452227
public loc_452236
public loc_45224c
public loc_452252
public loc_452264
public loc_452265
.text segment byte public use32 'CODE'
_ZN9CPathFind26SwitchOffNodeAndNeighboursEP9CPathNodePS1_S2_bb:
mov al, byte ptr [esp + 014h]
test al, al
push ebx
push edi
mov edi, dword ptr [esp + 0Ch]
mov bl, byte ptr [edi + 018h]
je short loc_452184
mov al, byte ptr [edi + 019h]
shl al, 5
xor al, bl
and al, 020h
mov dl, bl
xor dl, al
mov byte ptr [edi + 018h], dl
jmp short loc_452198
loc_452184:
mov dl, byte ptr [esp + 018h]
mov al, byte ptr [edi + 018h]
shl dl, 5
xor dl, bl
and dl, 020h
xor al, dl
mov byte ptr [edi + 018h], al
loc_452198:
mov eax, dword ptr [esp + 014h]
test eax, eax
mov ebx, dword ptr [esp + 010h]
mov dword ptr [ebx], 0
je short loc_4521b0
mov dword ptr [eax], 0
loc_4521b0:
push edi
call near ptr _ZN9CPathFind30CountNeighboursToBeSwitchedOffEP9CPathNode
cmp eax, 3
jge near ptr loc_452265
mov al, byte ptr [edi + 018h]
push ebp
xor ebp, ebp
test al, 0Fh
jbe near ptr loc_452264
push esi
mov edi, edi
loc_4521d0:
movzx eax, word ptr [edi + 012h]
movsx edx, word ptr [edi + 010h]
mov eax, dword ptr [ecx + eax*4 + 0A44h]
add edx, ebp
mov eax, dword ptr [eax + edx*4]
movzx edx, ax
mov dword ptr [esp + 014h], eax
mov eax, dword ptr [ecx + edx*4 + 0804h]
test eax, eax
je short loc_452252
mov esi, dword ptr [esp + 014h]
shr esi, 010h
imul esi, esi, 01Ch
add esi, eax
mov al, byte ptr [esi + 01Ah]
shr al, 4
cmp al, 1
je short loc_452252
cmp al, 2
je short loc_452252
mov al, byte ptr [esp + 024h]
test al, al
je short loc_452227
mov al, byte ptr [esi + 018h]
mov dl, byte ptr [esi + 019h]
shr al, 5
xor al, dl
test al, 1
jmp short loc_452236
loc_452227:
mov dl, byte ptr [esi + 018h]
mov al, byte ptr [esp + 020h]
shr dl, 5
and dl, 1
cmp dl, al
loc_452236:
je short loc_452252
push esi
call near ptr _ZN9CPathFind30CountNeighboursToBeSwitchedOffEP9CPathNode
cmp eax, 3
jge short loc_452252
cmp dword ptr [ebx], 0
jne short loc_45224c
mov dword ptr [ebx], esi
jmp short loc_452252
loc_45224c:
mov eax, dword ptr [esp + 01Ch]
mov dword ptr [eax], esi
loc_452252:
xor edx, edx
mov dl, byte ptr [edi + 018h]
inc ebp
and edx, 0Fh
cmp ebp, edx
jl near ptr loc_4521d0
pop esi
loc_452264:
pop ebp
loc_452265:
pop edi
pop ebx
ret 014h
db 090h,090h,090h,090h,090h,090h
.text ends
end
