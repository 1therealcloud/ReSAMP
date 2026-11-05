.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _IdentityMatrix:byte
extern _RwEngineInstance:byte
extern _RwFreeListPurge:near
extern __rwFreeListCreate:near
extern unk_c97c68:byte
extern unk_c97c70:byte
extern unk_c98070:byte
extern unk_c98080:byte
public sub_7f6b40
public loc_7f6b56
public loc_7f6b7c
public loc_7f6b92
public loc_7f6bb8
.text segment byte public use32 'CODE'
sub_7f6b40:
mov ecx, dword ptr ds:[unk_c98080]
push esi
push edi
xor edi, edi
cmp ecx, edi
mov dword ptr ds:[unk_c97c68], edi
je short loc_7f6b92
xor esi, esi
loc_7f6b56:
mov eax, dword ptr [esi + unk_c97c70]
cmp eax, edi
je short loc_7f6b7c
push eax
mov eax, dword ptr ds:[_RwEngineInstance]
push ecx
call dword ptr [eax + 0148h]
mov ecx, dword ptr ds:[unk_c98080]
add esp, 8
mov dword ptr [esi + unk_c97c70], edi
loc_7f6b7c:
add esi, 4
cmp esi, 0410h
jb short loc_7f6b56
push ecx
call near ptr _RwFreeListPurge
add esp, 4
jmp short loc_7f6bb8
loc_7f6b92:
push 030411h
push 010h
push 0Fh
push 040h
call near ptr __rwFreeListCreate
add esp, 010h
mov dword ptr ds:[unk_c98080], eax
mov ecx, 0104h
xor eax, eax
mov edi, offset unk_c97c70
rep stosd
loc_7f6bb8:
mov ecx, dword ptr ds:[unk_c98080]
mov edx, dword ptr ds:[_RwEngineInstance]
push 030411h
push ecx
call dword ptr [edx + 0144h]
mov ecx, 010h
mov esi, offset _IdentityMatrix
mov edi, eax
add esp, 8
mov dword ptr ds:[unk_c98070], eax
rep movsd
pop edi
pop esi
ret
db 090h,090h,090h,090h,090h,090h,090h
.text ends
end
