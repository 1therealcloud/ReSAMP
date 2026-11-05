.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _RwStreamWriteInt32:near
extern _RwStreamWriteReal:near
extern _Z13RwStreamWriteP8RwStreamPKvj:near
extern __rpSkinGeometryNativeWrite:near
extern __rpSkinSplitDataStreamWrite:near
extern unk_c978a8:byte
public _SkinGeometryWrite
public loc_7c6c8c
public loc_7c6ca5
public loc_7c6cc2
public loc_7c6cdb
public loc_7c6cf6
public loc_7c6d08
public loc_7c6d1a
.text segment byte public use32 'CODE'
_SkinGeometryWrite:
mov eax, dword ptr [esp + 0Ch]
mov ecx, dword ptr ds:[unk_c978a8]
push ebx
push esi
mov esi, dword ptr [ecx + eax*1]
push edi
mov edi, dword ptr [esp + 010h]
test esi, esi
je near ptr loc_7c6d1a
test dword ptr [eax + 8], 01000000h
jne near ptr loc_7c6d08
mov ebx, dword ptr [eax + 014h]
mov eax, dword ptr [esi]
xor edx, edx
and eax, 0FFh
mov dh, byte ptr [esi + 010h]
lea ecx, [esp + 018h]
mov dl, byte ptr [esi + 4]
push 4
shl edx, 8
or edx, eax
push ecx
push edi
mov dword ptr [esp + 024h], edx
call near ptr _RwStreamWriteInt32
add esp, 0Ch
test eax, eax
jne short loc_7c6c8c
pop edi
pop esi
pop ebx
ret
loc_7c6c8c:
mov edx, dword ptr [esi + 4]
mov eax, dword ptr [esi + 8]
push edx
push eax
push edi
call near ptr _Z13RwStreamWriteP8RwStreamPKvj
add esp, 0Ch
test eax, eax
jne short loc_7c6ca5
pop edi
pop esi
pop ebx
ret
loc_7c6ca5:
mov edx, dword ptr [esi + 014h]
lea ecx, [ebx*4]
push ecx
push edx
push edi
call near ptr _RwStreamWriteInt32
add esp, 0Ch
test eax, eax
jne short loc_7c6cc2
pop edi
pop esi
pop ebx
ret
loc_7c6cc2:
mov eax, dword ptr [esi + 018h]
shl ebx, 4
push ebx
push eax
push edi
call near ptr _RwStreamWriteReal
add esp, 0Ch
test eax, eax
jne short loc_7c6cdb
pop edi
pop esi
pop ebx
ret
loc_7c6cdb:
mov ecx, dword ptr [esi]
mov edx, dword ptr [esi + 0Ch]
shl ecx, 6
push ecx
push edx
push edi
call near ptr _RwStreamWriteReal
add esp, 0Ch
test eax, eax
jne short loc_7c6cf6
pop edi
pop esi
pop ebx
ret
loc_7c6cf6:
push esi
push edi
call near ptr __rpSkinSplitDataStreamWrite
add esp, 8
test eax, eax
jne short loc_7c6d1a
pop edi
pop esi
pop ebx
ret
loc_7c6d08:
push eax
push edi
call near ptr __rpSkinGeometryNativeWrite
add esp, 8
test eax, eax
jne short loc_7c6d1a
pop edi
pop esi
pop ebx
ret
loc_7c6d1a:
mov eax, edi
pop edi
pop esi
pop ebx
ret
.text ends
end
