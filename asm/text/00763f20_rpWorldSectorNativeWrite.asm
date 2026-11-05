.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _Id:byte
extern _RpWorldSectorGetWorld:near
extern _Z13RwStreamWriteP8RwStreamPKvj:near
extern _Z32_rpMaterialListFindMaterialIndexPK14RpMaterialListPK10RpMaterial:near
extern __rpMaterialListGetMaterial:near
extern __rwStreamWriteVersionedChunkHeader:near
public __rpWorldSectorNativeWrite
public loc_763f81
public loc_763f89
public loc_763f9b
public loc_763fad
public loc_763fc8
public loc_763ff4
public loc_764013
public loc_76403b
public loc_76405e
public loc_76407d
public loc_7640a6
public loc_7640dd
public loc_7640ea
public loc_7640f7
public loc_7640fe
public loc_764158
public loc_76417c
public loc_76419d
public loc_7641a4
.text segment byte public use32 'CODE'
__rpWorldSectorNativeWrite:
sub esp, 0B0h
push ebx
push ebp
push esi
mov esi, dword ptr [esp + 0C4h]
push edi
push esi
call near ptr _RpWorldSectorGetWorld
mov ecx, dword ptr [eax + 8]
add esp, 4
test ecx, 01000000h
mov dword ptr [esp + 018h], eax
je near ptr loc_76419d
mov eax, dword ptr [esi + 034h]
lea edx, [esp + 014h]
push edx
lea edx, [esp + 024h]
mov esi, dword ptr [eax + 8]
lea edi, [eax + 018h]
push edx
add esi, 8
mov eax, dword ptr [edi + 034h]
push eax
mov ecx, dword ptr [eax]
call dword ptr [ecx + 010h]
mov eax, dword ptr [esp + 014h]
lea ebx, [esi + eax*8 + 4]
mov eax, dword ptr [edi + 8]
test eax, eax
je short loc_763f81
mov ecx, dword ptr [edi + 038h]
lea ebx, [ebx + ecx*2]
loc_763f81:
lea eax, [edi + 018h]
mov ecx, 2
loc_763f89:
mov edx, dword ptr [eax - 8]
add ebx, 010h
test edx, edx
je short loc_763f9b
mov edx, dword ptr [edi + 03Ch]
imul edx, dword ptr [eax]
add ebx, edx
loc_763f9b:
add eax, 010h
dec ecx
jne short loc_763f89
mov eax, dword ptr [edi + 4]
test eax, eax
je short loc_763fc8
lea esi, [edi + 048h]
mov ebp, eax
loc_763fad:
mov eax, dword ptr [esi]
mov ecx, dword ptr [esp + 018h]
push eax
lea eax, [ecx + 010h]
push eax
call near ptr _Z32_rpMaterialListFindMaterialIndexPK14RpMaterialListPK10RpMaterial
mov dword ptr [esi], eax
add esp, 8
add esi, 024h
dec ebp
jne short loc_763fad
loc_763fc8:
mov ebp, dword ptr [esp + 0C4h]
push 0FFFFh
push 036003h
push ebx
push 1
push ebp
call near ptr __rwStreamWriteVersionedChunkHeader
add esp, 014h
test eax, eax
jne short loc_763ff4
pop edi
pop esi
pop ebp
pop ebx
add esp, 0B0h
ret
loc_763ff4:
push 4
push offset _Id
push ebp
call near ptr _Z13RwStreamWriteP8RwStreamPKvj
add esp, 0Ch
test eax, eax
jne short loc_764013
pop edi
pop esi
pop ebp
pop ebx
add esp, 0B0h
ret
loc_764013:
mov esi, dword ptr [esp + 0C8h]
push 4
mov edx, dword ptr [esi + 034h]
add edx, 8
push edx
push ebp
call near ptr _Z13RwStreamWriteP8RwStreamPKvj
add esp, 0Ch
test eax, eax
jne short loc_76403b
pop edi
pop esi
pop ebp
pop ebx
add esp, 0B0h
ret
loc_76403b:
mov eax, dword ptr [esi + 034h]
mov ecx, dword ptr [eax + 8]
add eax, 018h
push ecx
push eax
push ebp
call near ptr _Z13RwStreamWriteP8RwStreamPKvj
add esp, 0Ch
test eax, eax
jne short loc_76405e
pop edi
pop esi
pop ebp
pop ebx
add esp, 0B0h
ret
loc_76405e:
lea edx, [esp + 014h]
push 4
push edx
push ebp
call near ptr _Z13RwStreamWriteP8RwStreamPKvj
add esp, 0Ch
test eax, eax
jne short loc_76407d
pop edi
pop esi
pop ebp
pop ebx
add esp, 0B0h
ret
loc_76407d:
mov eax, dword ptr [esp + 014h]
lea edx, [esp + 020h]
lea ecx, [eax*8]
push ecx
push edx
push ebp
call near ptr _Z13RwStreamWriteP8RwStreamPKvj
add esp, 0Ch
test eax, eax
jne short loc_7640a6
pop edi
pop esi
pop ebp
pop ebx
add esp, 0B0h
ret
loc_7640a6:
mov eax, dword ptr [edi + 8]
xor ebx, ebx
cmp eax, ebx
je short loc_7640f7
lea edx, [esp + 010h]
push ebx
push edx
mov dword ptr [esp + 018h], ebx
mov ecx, dword ptr [eax]
push ebx
push ebx
push eax
xor esi, esi
call dword ptr [ecx + 02Ch]
mov eax, dword ptr [esp + 010h]
cmp eax, ebx
je short loc_7640dd
mov ecx, dword ptr [edi + 038h]
add ecx, ecx
push ecx
push eax
push ebp
call near ptr _Z13RwStreamWriteP8RwStreamPKvj
add esp, 0Ch
mov esi, eax
loc_7640dd:
mov eax, dword ptr [edi + 8]
push eax
mov edx, dword ptr [eax]
call dword ptr [edx + 030h]
cmp esi, ebx
jne short loc_7640f7
loc_7640ea:
pop edi
pop esi
pop ebp
xor eax, eax
pop ebx
add esp, 0B0h
ret
loc_7640f7:
mov dword ptr [esp + 010h], ebx
lea esi, [edi + 010h]
loc_7640fe:
push 010h
push esi
push ebp
call near ptr _Z13RwStreamWriteP8RwStreamPKvj
add esp, 0Ch
test eax, eax
je short loc_7640ea
mov eax, dword ptr [esi]
test eax, eax
je short loc_764158
lea edx, [esp + 01Ch]
push 0800h
push edx
mov edx, dword ptr [esi + 8]
imul edx, dword ptr [edi + 03Ch]
mov ecx, dword ptr [eax]
push edx
mov edx, dword ptr [esi + 4]
push edx
push eax
call dword ptr [ecx + 02Ch]
test eax, eax
jne short loc_764158
mov eax, dword ptr [esi + 8]
mov ecx, dword ptr [esp + 01Ch]
imul eax, dword ptr [edi + 03Ch]
push eax
push ecx
push ebp
call near ptr _Z13RwStreamWriteP8RwStreamPKvj
mov ebx, eax
mov eax, dword ptr [esi]
add esp, 0Ch
mov edx, dword ptr [eax]
push eax
call dword ptr [edx + 030h]
test ebx, ebx
je short loc_7640ea
loc_764158:
mov eax, dword ptr [esp + 010h]
add esi, 010h
inc eax
cmp eax, 2
mov dword ptr [esp + 010h], eax
jb short loc_7640fe
mov eax, dword ptr [edi + 4]
test eax, eax
je short loc_7641a4
mov ecx, dword ptr [esp + 018h]
lea esi, [edi + 048h]
mov edi, eax
lea ebx, [ecx + 010h]
loc_76417c:
mov edx, dword ptr [esi]
push edx
push ebx
call near ptr __rpMaterialListGetMaterial
mov dword ptr [esi], eax
add esp, 8
add esi, 024h
dec edi
jne short loc_76417c
pop edi
mov eax, ebp
pop esi
pop ebp
pop ebx
add esp, 0B0h
ret
loc_76419d:
mov ebp, dword ptr [esp + 0C4h]
loc_7641a4:
pop edi
mov eax, ebp
pop esi
pop ebp
pop ebx
add esp, 0B0h
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
