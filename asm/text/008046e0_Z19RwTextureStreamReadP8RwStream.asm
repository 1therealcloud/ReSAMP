.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _RwTextureGetAutoMipmapping:near
extern _Z10RwErrorSetP7RwError:near
extern _Z12RwStreamReadP8RwStreamPvj:near
extern _Z13RwTextureReadPKcS0_:near
extern _Z17RwStreamFindChunkP8RwStreamjPjS1_:near
extern _Z22RwTextureGetMipmappingv:near
extern _Z22RwTextureSetMipmappingi:near
extern _Z26RwTextureSetAutoMipmappingi:near
extern _Z8_rwerroriz:near
extern __rwPluginRegistryReadDataChunks:near
extern __rwPluginRegistrySkipDataChunks:near
extern __rwStringStreamFindAndRead:near
extern _textureTKList:byte
public _Z19RwTextureStreamReadP8RwStream
public loc_804771
public loc_8047ac
public loc_8047bf
public loc_8047c1
public loc_8047c9
public loc_804801
public loc_80482f
public loc_804871
public loc_804883
public loc_8048af
public loc_8048d2
.text segment byte public use32 'CODE'
_Z19RwTextureStreamReadP8RwStream:
sub esp, 0110h
lea eax, [esp + 0Ch]
lea ecx, [esp + 8]
push ebx
push ebp
push esi
mov esi, dword ptr [esp + 0120h]
push edi
push eax
push ecx
push 1
push esi
call near ptr _Z17RwStreamFindChunkP8RwStreamjPjS1_
add esp, 010h
test eax, eax
je near ptr loc_8048d2
mov eax, dword ptr [esp + 01Ch]
cmp eax, 034000h
jb near ptr loc_8048af
cmp eax, 036003h
ja near ptr loc_8048af
mov edx, dword ptr [esp + 018h]
lea eax, [esp + 010h]
push edx
push eax
push esi
mov dword ptr [esp + 01Ch], 0
call near ptr _Z12RwStreamReadP8RwStreamPvj
mov ecx, dword ptr [esp + 024h]
add esp, 0Ch
cmp eax, ecx
jne near ptr loc_8048d2
mov eax, dword ptr [esp + 010h]
mov esi, eax
and esi, 0FFh
test ah, 0F0h
jne short loc_804771
mov ecx, eax
and ecx, 0F00h
shl ecx, 4
or eax, ecx
mov dword ptr [esp + 010h], eax
loc_804771:
xor ebx, ebx
mov bl, byte ptr [esp + 012h]
call near ptr _Z22RwTextureGetMipmappingv
mov edi, eax
call near ptr _RwTextureGetAutoMipmapping
cmp esi, 3
mov ebp, eax
je short loc_8047ac
cmp esi, 4
je short loc_8047ac
cmp esi, 5
je short loc_8047ac
cmp esi, 6
je short loc_8047ac
push 0
call near ptr _Z22RwTextureSetMipmappingi
push 0
call near ptr _Z26RwTextureSetAutoMipmappingi
add esp, 8
jmp short loc_8047c9
loc_8047ac:
push 1
call near ptr _Z22RwTextureSetMipmappingi
add esp, 4
test bl, 1
je short loc_8047bf
push 0
jmp short loc_8047c1
loc_8047bf:
push 1
loc_8047c1:
call near ptr _Z26RwTextureSetAutoMipmappingi
add esp, 4
loc_8047c9:
mov ebx, dword ptr [esp + 0124h]
lea edx, [esp + 0A0h]
push ebx
push edx
call near ptr __rwStringStreamFindAndRead
add esp, 8
test eax, eax
jne short loc_804801
push edi
call near ptr _Z22RwTextureSetMipmappingi
push ebp
call near ptr _Z26RwTextureSetAutoMipmappingi
add esp, 8
xor eax, eax
pop edi
pop esi
pop ebp
pop ebx
add esp, 0110h
ret
loc_804801:
lea eax, [esp + 020h]
push ebx
push eax
call near ptr __rwStringStreamFindAndRead
add esp, 8
test eax, eax
jne short loc_80482f
push edi
call near ptr _Z22RwTextureSetMipmappingi
push ebp
call near ptr _Z26RwTextureSetAutoMipmappingi
add esp, 8
xor eax, eax
pop edi
pop esi
pop ebp
pop ebx
add esp, 0110h
ret
loc_80482f:
lea ecx, [esp + 020h]
lea edx, [esp + 0A0h]
push ecx
push edx
call near ptr _Z13RwTextureReadPKcS0_
mov esi, eax
add esp, 8
test esi, esi
jne short loc_804871
push ebx
push offset _textureTKList
call near ptr __rwPluginRegistrySkipDataChunks
push edi
call near ptr _Z22RwTextureSetMipmappingi
push ebp
call near ptr _Z26RwTextureSetAutoMipmappingi
add esp, 010h
xor eax, eax
pop edi
pop esi
pop ebp
pop ebx
add esp, 0110h
ret
loc_804871:
cmp dword ptr [esi + 054h], 1
jne short loc_804883
mov eax, dword ptr [esp + 010h]
and eax, 0FFFFh
mov dword ptr [esi + 050h], eax
loc_804883:
push edi
call near ptr _Z22RwTextureSetMipmappingi
push ebp
call near ptr _Z26RwTextureSetAutoMipmappingi
push esi
push ebx
push offset _textureTKList
call near ptr __rwPluginRegistryReadDataChunks
add esp, 014h
neg eax
sbb eax, eax
pop edi
and eax, esi
pop esi
pop ebp
pop ebx
add esp, 0110h
ret
loc_8048af:
push 080000004h
mov dword ptr [esp + 014h], 1
call near ptr _Z8_rwerroriz
lea ecx, [esp + 014h]
mov dword ptr [esp + 018h], eax
push ecx
call near ptr _Z10RwErrorSetP7RwError
add esp, 8
loc_8048d2:
pop edi
pop esi
pop ebp
xor eax, eax
pop ebx
add esp, 0110h
ret
db 090h
.text ends
end
