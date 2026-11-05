.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _RpSkinGeometrySetSkin:near
extern _RwEngineInstance:byte
extern _RwStreamReadInt32:near
extern _Z10RwErrorSetP7RwError:near
extern _Z17RwStreamFindChunkP8RwStreamjPjS1_:near
extern _Z8_rwerroriz:near
extern unk_c978b8:byte
public __rpSkinGeometryNativeRead
public loc_7c894f
public loc_7c8972
.text segment byte public use32 'CODE'
__rpSkinGeometryNativeRead:
sub esp, 010h
lea eax, [esp + 014h]
lea ecx, [esp + 4]
push ebx
mov ebx, dword ptr [esp + 018h]
push esi
push eax
push ecx
push 1
push ebx
call near ptr _Z17RwStreamFindChunkP8RwStreamjPjS1_
add esp, 010h
test eax, eax
je near ptr loc_7c8972
mov eax, dword ptr [esp + 01Ch]
cmp eax, 034000h
jb short loc_7c894f
cmp eax, 036003h
ja short loc_7c894f
lea edx, [esp + 8]
push 4
push edx
push ebx
call near ptr _RwStreamReadInt32
add esp, 0Ch
test eax, eax
je short loc_7c8972
cmp dword ptr [esp + 8], 9
jne short loc_7c8972
mov eax, dword ptr ds:[unk_c978b8]
mov ecx, dword ptr ds:[_RwEngineInstance]
push edi
push 030116h
push eax
call dword ptr [ecx + 0144h]
mov esi, eax
mov ecx, 010h
xor eax, eax
mov edi, esi
push 4
push esi
rep stosd
push ebx
call near ptr _RwStreamReadInt32
add esp, 014h
test eax, eax
pop edi
je short loc_7c8972
mov edx, dword ptr [esp + 020h]
push esi
push edx
call near ptr _RpSkinGeometrySetSkin
add esp, 8
mov eax, ebx
pop esi
pop ebx
add esp, 010h
ret
loc_7c894f:
push 080000004h
mov dword ptr [esp + 014h], 0116h
call near ptr _Z8_rwerroriz
mov dword ptr [esp + 018h], eax
lea eax, [esp + 014h]
push eax
call near ptr _Z10RwErrorSetP7RwError
add esp, 8
loc_7c8972:
pop esi
xor eax, eax
pop ebx
add esp, 010h
ret
db 090h,090h,090h,090h,090h,090h
.text ends
end
