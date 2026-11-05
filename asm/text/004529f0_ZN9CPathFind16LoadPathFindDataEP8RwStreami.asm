.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _Z12RwStreamReadP8RwStreamPvj:near
extern _ZN10CMemoryMgr6MallocEj:near
extern _ZN9CPathFind32SwitchRoadsOffInAreaForOneRegionEffffffbbib:near
public _ZN9CPathFind16LoadPathFindDataEP8RwStreami
public loc_452a85
public loc_452a96
public loc_452aca
public loc_452ad5
public loc_452ba0
public loc_452bbc
public loc_452bd0
public loc_452bfd
public loc_452c10
public loc_452c4b
public loc_452c61
.text segment byte public use32 'CODE'
_ZN9CPathFind16LoadPathFindDataEP8RwStreami:
push ebx
mov ebx, dword ptr [esp + 8]
push ebp
push esi
push edi
mov edi, dword ptr [esp + 018h]
mov esi, ecx
lea eax, [esi + edi*4 + 0FA4h]
push 4
push eax
push ebx
call near ptr _Z12RwStreamReadP8RwStreamPvj
push 4
lea eax, [esi + edi*4 + 010C4h]
push eax
push ebx
call near ptr _Z12RwStreamReadP8RwStreamPvj
push 4
lea ecx, [esi + edi*4 + 011E4h]
push ecx
push ebx
call near ptr _Z12RwStreamReadP8RwStreamPvj
lea eax, [esi + edi*4 + 01304h]
push 4
push eax
push ebx
call near ptr _Z12RwStreamReadP8RwStreamPvj
push 4
lea ebp, [esi + edi*4 + 01424h]
push ebp
push ebx
call near ptr _Z12RwStreamReadP8RwStreamPvj
mov eax, dword ptr [esi + edi*4 + 0FA4h]
add esp, 03Ch
test eax, eax
push 0
je short loc_452a85
imul eax, eax, 01Ch
push eax
call near ptr _ZN10CMemoryMgr6MallocEj
mov edx, dword ptr [esi + edi*4 + 0FA4h]
imul edx, edx, 01Ch
push edx
push eax
push ebx
mov dword ptr [esi + edi*4 + 0804h], eax
call near ptr _Z12RwStreamReadP8RwStreamPvj
add esp, 014h
jmp short loc_452a96
loc_452a85:
push 01Ch
call near ptr _ZN10CMemoryMgr6MallocEj
add esp, 8
mov dword ptr [esi + edi*4 + 0804h], eax
loc_452a96:
mov eax, dword ptr [esi + edi*4 + 01304h]
test eax, eax
je short loc_452aca
imul eax, eax, 0Eh
push 0
push eax
call near ptr _ZN10CMemoryMgr6MallocEj
mov ecx, dword ptr [esi + edi*4 + 01304h]
imul ecx, ecx, 0Eh
push ecx
push eax
push ebx
mov dword ptr [esi + edi*4 + 0924h], eax
call near ptr _Z12RwStreamReadP8RwStreamPvj
add esp, 014h
jmp short loc_452ad5
loc_452aca:
mov dword ptr [esi + edi*4 + 0924h], 0
loc_452ad5:
mov eax, dword ptr [ebp]
xor ecx, ecx
cmp eax, ecx
je near ptr loc_452ba0
push ecx
lea edx, [eax*4 + 0300h]
push edx
call near ptr _ZN10CMemoryMgr6MallocEj
mov dword ptr [esi + edi*4 + 0A44h], eax
mov eax, dword ptr [ebp]
shl eax, 1
push 0
push eax
call near ptr _ZN10CMemoryMgr6MallocEj
mov ecx, dword ptr [ebp]
add ecx, 0C0h
push 0
push ecx
mov dword ptr [esi + edi*4 + 0DA4h], eax
call near ptr _ZN10CMemoryMgr6MallocEj
mov edx, dword ptr [ebp]
add edx, 0C0h
push 0
push edx
mov dword ptr [esi + edi*4 + 0B64h], eax
call near ptr _ZN10CMemoryMgr6MallocEj
mov edx, dword ptr [esi + edi*4 + 0A44h]
mov dword ptr [esi + edi*4 + 0C84h], eax
mov eax, dword ptr [ebp]
lea ecx, [eax*4 + 0300h]
push ecx
push edx
push ebx
call near ptr _Z12RwStreamReadP8RwStreamPvj
mov eax, dword ptr [ebp]
mov ecx, dword ptr [esi + edi*4 + 0DA4h]
shl eax, 1
push eax
push ecx
push ebx
call near ptr _Z12RwStreamReadP8RwStreamPvj
mov edx, dword ptr [ebp]
mov eax, dword ptr [esi + edi*4 + 0B64h]
add edx, 0C0h
push edx
push eax
push ebx
call near ptr _Z12RwStreamReadP8RwStreamPvj
mov ecx, dword ptr [ebp]
mov edx, dword ptr [esi + edi*4 + 0C84h]
add esp, 044h
add ecx, 0C0h
push ecx
push edx
push ebx
call near ptr _Z12RwStreamReadP8RwStreamPvj
add esp, 0Ch
jmp short loc_452bbc
loc_452ba0:
mov dword ptr [esi + edi*4 + 0A44h], ecx
mov dword ptr [esi + edi*4 + 0DA4h], ecx
mov dword ptr [esi + edi*4 + 0B64h], ecx
mov dword ptr [esi + edi*4 + 0C84h], ecx
loc_452bbc:
mov eax, dword ptr [esi + edi*4 + 0FA4h]
xor ecx, ecx
test eax, eax
jle short loc_452bfd
xor ebp, ebp
jmp short loc_452bd0
nop
nop
nop
loc_452bd0:
mov eax, dword ptr [esi + edi*4 + 0804h]
mov dl, byte ptr [ebp + eax*1 + 018h]
mov bl, byte ptr [ebp + eax*1 + 019h]
add eax, ebp
shr dl, 5
xor dl, bl
and dl, 1
xor bl, dl
mov byte ptr [eax + 019h], bl
mov eax, dword ptr [esi + edi*4 + 0FA4h]
inc ecx
add ebp, 01Ch
cmp ecx, eax
jl short loc_452bd0
loc_452bfd:
mov eax, dword ptr [esi + 03568h]
xor ebp, ebp
test eax, eax
jle short loc_452c4b
lea ebx, [esi + 03584h]
nop
loc_452c10:
mov edx, dword ptr [ebx - 4]
push 0
xor eax, eax
mov al, byte ptr [ebx + 1]
xor ecx, ecx
mov cl, byte ptr [ebx]
push edi
push eax
mov eax, dword ptr [ebx - 8]
push ecx
mov ecx, dword ptr [ebx - 0Ch]
push edx
mov edx, dword ptr [ebx - 010h]
push eax
mov eax, dword ptr [ebx - 014h]
push ecx
mov ecx, dword ptr [ebx - 018h]
push edx
push eax
push ecx
mov ecx, esi
call near ptr _ZN9CPathFind32SwitchRoadsOffInAreaForOneRegionEffffffbbib
mov eax, dword ptr [esi + 03568h]
inc ebp
add ebx, 01Ch
cmp ebp, eax
jl short loc_452c10
loc_452c4b:
shl edi, 6
lea eax, [esi + edi*1 + 01544h]
pop edi
pop esi
pop ebp
mov ecx, 010h
or edx, 0FFFFFFFFh
pop ebx
loc_452c61:
mov dword ptr [eax + 01000h], edx
mov dword ptr [eax], edx
add eax, 4
dec ecx
jne short loc_452c61
ret 8
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
