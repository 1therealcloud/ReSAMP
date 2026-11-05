.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _Z13RwStreamWriteP8RwStreamPKvj:near
extern __rwPluginRegistryGetSize:near
extern __rwPluginRegistryWriteDataChunks:near
extern __rwStreamWriteVersionedChunkHeader:near
extern __rwStringStreamGetSize:near
extern __rwStringStreamWrite:near
extern _textureTKList:byte
public _RwTextureStreamWrite
public loc_804635
public loc_804655
public loc_804668
public loc_80466a
public loc_80469a
public loc_8046ad
public loc_8046c0
.text segment byte public use32 'CODE'
_RwTextureStreamWrite:
push ebx
push ebp
push esi
push edi
mov edi, dword ptr [esp + 014h]
lea ebx, [edi + 010h]
push ebx
call near ptr __rwStringStreamGetSize
lea ebp, [edi + 030h]
mov esi, eax
push ebp
add esi, 01Ch
call near ptr __rwStringStreamGetSize
push edi
push offset _textureTKList
lea esi, [esi + eax*1 + 0Ch]
call near ptr __rwPluginRegistryGetSize
lea eax, [esi + eax*1 + 0Ch]
mov esi, dword ptr [esp + 028h]
push 0FFFFh
push 036003h
push eax
push 6
push esi
call near ptr __rwStreamWriteVersionedChunkHeader
add esp, 024h
test eax, eax
jne short loc_804635
pop edi
pop esi
pop ebp
pop ebx
ret
loc_804635:
push 0FFFFh
push 036003h
push 4
push 1
push esi
call near ptr __rwStreamWriteVersionedChunkHeader
add esp, 014h
test eax, eax
jne short loc_804655
pop edi
pop esi
pop ebp
pop ebx
ret
loc_804655:
mov eax, dword ptr [edi]
test eax, eax
je short loc_804668
test byte ptr [eax + 023h], 010h
jne short loc_804668
mov eax, 1
jmp short loc_80466a
loc_804668:
xor eax, eax
loc_80466a:
mov ecx, dword ptr [edi + 050h]
and eax, 0FFh
shl eax, 010h
and ecx, 0FFFFh
lea edx, [esp + 014h]
push 4
or eax, ecx
push edx
push esi
mov dword ptr [esp + 020h], eax
call near ptr _Z13RwStreamWriteP8RwStreamPKvj
add esp, 0Ch
test eax, eax
jne short loc_80469a
pop edi
pop esi
pop ebp
pop ebx
ret
loc_80469a:
push esi
push ebx
call near ptr __rwStringStreamWrite
add esp, 8
test eax, eax
jne short loc_8046ad
pop edi
pop esi
pop ebp
pop ebx
ret
loc_8046ad:
push esi
push ebp
call near ptr __rwStringStreamWrite
add esp, 8
test eax, eax
jne short loc_8046c0
pop edi
pop esi
pop ebp
pop ebx
ret
loc_8046c0:
push edi
push esi
push offset _textureTKList
call near ptr __rwPluginRegistryWriteDataChunks
add esp, 0Ch
neg eax
sbb eax, eax
and eax, edi
pop edi
pop esi
pop ebp
pop ebx
ret
db 090h,090h,090h,090h,090h,090h
.text ends
end
