.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _ZN9CPathFind30CountNeighboursToBeSwitchedOffEP9CPathNode
public loc_45051c
public loc_45054d
public loc_450555
.text segment byte public use32 'CODE'
_ZN9CPathFind30CountNeighboursToBeSwitchedOffEP9CPathNode:
mov edx, dword ptr [esp + 4]
xor eax, eax
mov al, byte ptr [edx + 018h]
push ebp
push esi
xor ebp, ebp
mov esi, eax
and esi, 0Fh
jle short loc_450555
movzx eax, word ptr [edx + 012h]
movsx edx, word ptr [edx + 010h]
mov eax, dword ptr [ecx + eax*4 + 0A44h]
push ebx
push edi
lea edi, [eax + edx*4]
mov ebx, esi
lea ebx, [ebx]
loc_45051c:
mov edx, dword ptr [edi]
mov dword ptr [esp + 014h], edx
movzx edx, dx
mov esi, dword ptr [ecx + edx*4 + 0804h]
test esi, esi
je short loc_45054d
mov edx, dword ptr [esp + 014h]
shr edx, 010h
imul edx, edx, 01Ch
add edx, esi
mov dl, byte ptr [edx + 01Ah]
shr dl, 4
cmp dl, 1
je short loc_45054d
cmp dl, 2
je short loc_45054d
inc ebp
loc_45054d:
add edi, 4
dec ebx
jne short loc_45051c
pop edi
pop ebx
loc_450555:
pop esi
mov eax, ebp
pop ebp
ret 4
db 0EBh,01Bh ; jmp 0x450579
db 089h,09Dh
.text ends
end
