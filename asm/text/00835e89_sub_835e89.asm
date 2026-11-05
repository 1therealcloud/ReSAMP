.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern ___add_12:near
extern ___shl_12:near
extern sub_82aad4:near
extern unk_8e31bc:byte
public sub_835e89
public loc_835ebb
public loc_835f07
public loc_835f0f
public loc_835f3b
public loc_835f42
public loc_835f50
.text segment byte public use32 'CODE'
sub_835e89:
push ebp
mov ebp, esp
sub esp, 014h
mov eax, dword ptr ds:[unk_8e31bc]
xor eax, dword ptr [ebp + 4]
push ebx
mov ebx, dword ptr [ebp + 010h]
xor edx, edx
mov dword ptr [ebp - 4], eax
mov eax, dword ptr [ebp + 0Ch]
cmp eax, edx
push esi
push edi
mov dword ptr [ebp - 8], 0404Eh
mov dword ptr [ebx], edx
mov dword ptr [ebx + 4], edx
mov dword ptr [ebx + 8], edx
jbe short loc_835f07
mov dword ptr [ebp + 010h], eax
loc_835ebb:
mov esi, ebx
lea edi, [ebp - 014h]
movsd
movsd
push ebx
movsd
call near ptr ___shl_12
push ebx
call near ptr ___shl_12
lea eax, [ebp - 014h]
push eax
push ebx
call near ptr ___add_12
push ebx
call near ptr ___shl_12
mov eax, dword ptr [ebp + 8]
movsx eax, byte ptr [eax]
and dword ptr [ebp - 010h], 0
and dword ptr [ebp - 0Ch], 0
mov dword ptr [ebp - 014h], eax
lea eax, [ebp - 014h]
push eax
push ebx
call near ptr ___add_12
add esp, 01Ch
inc dword ptr [ebp + 8]
dec dword ptr [ebp + 010h]
jne short loc_835ebb
xor edx, edx
loc_835f07:
cmp dword ptr [ebx + 8], edx
jne short loc_835f3b
mov edi, dword ptr [ebx + 8]
loc_835f0f:
mov ecx, dword ptr [ebx + 4]
add dword ptr [ebp - 8], 0FFF0h
mov eax, ecx
shr eax, 010h
mov edi, eax
mov eax, dword ptr [ebx]
mov esi, eax
shr esi, 010h
shl ecx, 010h
or esi, ecx
shl eax, 010h
cmp edi, edx
mov dword ptr [ebx + 4], esi
mov dword ptr [ebx], eax
je short loc_835f0f
mov dword ptr [ebx + 8], edi
loc_835f3b:
mov esi, 08000h
jmp short loc_835f50
loc_835f42:
push ebx
call near ptr ___shl_12
add dword ptr [ebp - 8], 0FFFFh
pop ecx
loc_835f50:
test dword ptr [ebx + 8], esi
je short loc_835f42
mov ecx, dword ptr [ebp - 4]
mov ax, word ptr [ebp - 8]
xor ecx, dword ptr [ebp + 4]
pop edi
pop esi
mov word ptr [ebx + 0Ah], ax
pop ebx
call near ptr sub_82aad4
leave
ret
.text ends
end
