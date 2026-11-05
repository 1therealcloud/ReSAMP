.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _Z13RwStreamWriteP8RwStreamPKvj:near
extern __rwStreamWriteVersionedChunkHeader:near
public sub_803d00
public loc_803d25
public loc_803d49
public loc_803d6a
public loc_803dc8
.text segment byte public use32 'CODE'
sub_803d00:
sub esp, 010h
push esi
mov esi, dword ptr [esp + 018h]
push edi
mov eax, dword ptr [esi + 8]
mov ecx, dword ptr [esi + 0Ch]
imul eax, dword ptr [esi + 010h]
add eax, 01Ch
cmp ecx, 8
jg short loc_803d25
mov edx, 1
shl edx, cl
lea eax, [eax + edx*4]
loc_803d25:
mov edi, dword ptr [esp + 020h]
push 0FFFFh
push 036003h
push eax
push 018h
push edi
call near ptr __rwStreamWriteVersionedChunkHeader
add esp, 014h
test eax, eax
jne short loc_803d49
pop edi
pop esi
add esp, 010h
ret
loc_803d49:
push 0FFFFh
push 036003h
push 010h
push 1
push edi
call near ptr __rwStreamWriteVersionedChunkHeader
add esp, 014h
test eax, eax
jne short loc_803d6a
pop edi
pop esi
add esp, 010h
ret
loc_803d6a:
mov ecx, dword ptr [esi + 8]
mov eax, dword ptr [esi + 4]
mov edx, dword ptr [esi + 0Ch]
mov dword ptr [esp + 0Ch], ecx
lea ecx, [esp + 8]
mov dword ptr [esp + 8], eax
mov eax, dword ptr [esi + 010h]
push 010h
push ecx
push edi
mov dword ptr [esp + 01Ch], edx
mov dword ptr [esp + 020h], eax
call near ptr _Z13RwStreamWriteP8RwStreamPKvj
mov edx, dword ptr [esi + 8]
mov eax, dword ptr [esi + 014h]
imul edx, dword ptr [esi + 010h]
push edx
push eax
push edi
call near ptr _Z13RwStreamWriteP8RwStreamPKvj
mov ecx, dword ptr [esi + 0Ch]
add esp, 018h
cmp ecx, 8
jg short loc_803dc8
mov edx, 1
mov eax, dword ptr [esi + 018h]
shl edx, cl
shl edx, 2
push edx
push eax
push edi
call near ptr _Z13RwStreamWriteP8RwStreamPKvj
add esp, 0Ch
loc_803dc8:
mov eax, esi
pop edi
pop esi
add esp, 010h
ret
.text ends
end
