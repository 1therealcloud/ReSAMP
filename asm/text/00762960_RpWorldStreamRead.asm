.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _PlaneSectorStreamRead:near
extern _RpWorldSetSectorRenderCallBack:near
extern _RpWorldUnlock:near
extern _RwEngineInstance:byte
extern _WorldSectorStreamRead:near
extern _Z10RwErrorSetP7RwError:near
extern _Z12RwStreamReadP8RwStreamPvj:near
extern _Z14RpWorldDestroyP7RpWorld:near
extern _Z17RwStreamFindChunkP8RwStreamjPjS1_:near
extern _Z20RpMaterialSetTextureP10RpMaterialP9RwTexture:near
extern _Z27_rwPluginRegistryInitObjectPK16RwPluginRegistryPv:near
extern _Z8_rwerroriz:near
extern __rpMaterialListStreamRead:near
extern __rpWorldFindBBox:near
extern __rpWorldRegisterWorld:near
extern __rpWorldSetupSectorBoundingBoxes:near
extern __rpWorldUnregisterWorld:near
extern __rwPluginRegistryInvokeRights:near
extern __rwPluginRegistryReadDataChunks:near
extern _sectorTKList:byte
extern _worldTKList:byte
extern fMinusOne:byte
extern unk_c94c14:byte
extern unk_c94c18:byte
public _RpWorldStreamRead
public loc_762a51
public loc_762a7c
public loc_762aa4
public loc_762ad0
public loc_762adb
public loc_762ae3
public loc_762af7
public loc_762afe
public loc_762b0a
public loc_762b11
public loc_762b5d
public loc_762c24
public loc_762c65
public loc_762c9d
public loc_762ce0
public loc_762d16
public loc_762d3b
public loc_762d82
public loc_762da5
public loc_762db3
public loc_762dce
public loc_762de4
public loc_762dec
public loc_762e39
public loc_762e58
public loc_762e7b
public loc_762e88
public loc_762ebe
public loc_762ef4
public loc_762f0f
public loc_762f17
.text segment byte public use32 'CODE'
_RpWorldStreamRead:
sub esp, 08Ch
lea eax, [esp + 010h]
lea ecx, [esp + 0Ch]
push ebx
push ebp
push esi
mov esi, dword ptr [esp + 09Ch]
push edi
push eax
push ecx
push 1
push esi
call near ptr _Z17RwStreamFindChunkP8RwStreamjPjS1_
add esp, 010h
test eax, eax
je near ptr loc_762f17
mov edx, dword ptr [esp + 020h]
cmp edx, 034000h
jb near ptr loc_762ef4
cmp edx, 036003h
ja near ptr loc_762ef4
mov ecx, 010h
xor eax, eax
lea edi, [esp + 028h]
cmp edx, 034001h
rep stosd
jae near ptr loc_762a51
mov edx, dword ptr [esp + 01Ch]
mov ecx, 0Dh
lea edi, [esp + 068h]
push edx
rep stosd
lea eax, [esp + 06Ch]
push eax
push esi
call near ptr _Z12RwStreamReadP8RwStreamPvj
mov ecx, dword ptr [esp + 028h]
add esp, 0Ch
cmp eax, ecx
jne near ptr loc_762f17
mov eax, dword ptr [esp + 070h]
mov ecx, dword ptr [esp + 068h]
mov edx, dword ptr [esp + 06Ch]
mov dword ptr [esp + 030h], eax
mov eax, dword ptr [esp + 090h]
mov dword ptr [esp + 028h], ecx
mov ecx, dword ptr [esp + 074h]
mov dword ptr [esp + 02Ch], edx
mov edx, dword ptr [esp + 084h]
mov dword ptr [esp + 044h], eax
mov eax, dword ptr [esp + 094h]
mov dword ptr [esp + 034h], ecx
mov ecx, dword ptr [esp + 08Ch]
mov dword ptr [esp + 038h], edx
mov edx, dword ptr [esp + 088h]
mov dword ptr [esp + 048h], eax
mov eax, dword ptr [esp + 098h]
mov dword ptr [esp + 03Ch], edx
mov dword ptr [esp + 040h], ecx
mov dword ptr [esp + 04Ch], eax
jmp short loc_762a7c
loc_762a51:
mov ecx, dword ptr [esp + 01Ch]
lea edx, [esp + 028h]
push ecx
push edx
push esi
call near ptr _Z12RwStreamReadP8RwStreamPvj
mov ecx, dword ptr [esp + 028h]
add esp, 0Ch
cmp eax, ecx
jne near ptr loc_762f17
mov eax, dword ptr [esp + 04Ch]
mov ecx, dword ptr [esp + 040h]
mov edx, dword ptr [esp + 03Ch]
loc_762a7c:
mov esi, dword ptr [esp + 048h]
test esi, esi
jle short loc_762aa4
push 080000004h
mov dword ptr [esp + 014h], 2
call near ptr _Z8_rwerroriz
mov dword ptr [esp + 018h], eax
lea eax, [esp + 014h]
push eax
jmp near ptr loc_762f0f
loc_762aa4:
mov esi, dword ptr ds:[_sectorTKList]
mov edi, dword ptr ds:[_worldTKList]
imul esi, dword ptr [esp + 044h]
lea ecx, [ecx + ecx*2]
add edi, esi
test eax, 0FF0000h
lea esi, [edi + ecx*8]
mov dword ptr [esp + 010h], eax
je short loc_762ad0
xor ebx, ebx
mov bl, byte ptr [esp + 04Eh]
jmp short loc_762ae3
loc_762ad0:
test al, al
jns short loc_762adb
mov ebx, 2
jmp short loc_762ae3
loc_762adb:
mov ebx, eax
shr ebx, 2
and ebx, 1
loc_762ae3:
test eax, 01000000h
jne short loc_762b11
lea ecx, [edx + edx*2]
test al, 010h
lea esi, [esi + ecx*4]
je short loc_762af7
lea esi, [esi + edx*4]
loc_762af7:
test al, 8
je short loc_762afe
lea esi, [esi + edx*4]
loc_762afe:
test ebx, ebx
jbe short loc_762b0a
mov eax, ebx
imul eax, edx
lea esi, [esi + eax*8]
loc_762b0a:
mov ecx, dword ptr [esp + 038h]
lea esi, [esi + ecx*8]
loc_762b11:
mov edx, dword ptr ds:[_RwEngineInstance]
push 03000Bh
push esi
call dword ptr [edx + 0134h]
add esp, 8
mov ebp, eax
test ebp, ebp
push esi
jne short loc_762b5d
push 080000013h
mov dword ptr [esp + 018h], 2
call near ptr _Z8_rwerroriz
mov dword ptr [esp + 01Ch], eax
lea eax, [esp + 018h]
push eax
call near ptr _Z10RwErrorSetP7RwError
add esp, 0Ch
xor eax, eax
pop edi
pop esi
pop ebp
pop ebx
add esp, 08Ch
ret
loc_762b5d:
mov ecx, esi
xor eax, eax
mov edx, ecx
mov edi, ebp
shr ecx, 2
rep stosd
mov ecx, edx
push ebp
and ecx, 3
rep stosb
mov eax, dword ptr ds:[_worldTKList]
lea ecx, [eax + ebp*1]
mov dword ptr [esp + 02Ch], ecx
mov byte ptr [ebp], 7
mov byte ptr [ebp + 1], 0
mov byte ptr [ebp + 2], 0
mov dword ptr [ebp + 4], 0
mov byte ptr [ebp + 3], 1
call near ptr __rpWorldRegisterWorld
mov edi, dword ptr [esp + 018h]
mov dword ptr [ebp + 0Ch], 2
mov dword ptr [ebp + 8], edi
lea eax, [ebp + 034h]
fld dword ptr [esp + 034h]
fmul dword ptr ds:[fMinusOne]
lea edx, [esp + 020h]
xor ecx, ecx
push edx
lea esi, [ebp + 02Ch]
fstp dword ptr [ebp + 044h]
fld dword ptr [esp + 03Ch]
fmul dword ptr ds:[fMinusOne]
push ecx
push 8
fstp dword ptr [ebp + 048h]
fld dword ptr [esp + 048h]
fmul dword ptr ds:[fMinusOne]
mov dword ptr [ebp + 020h], ebx
mov ebx, dword ptr [esp + 0B4h]
mov dword ptr [eax], eax
mov dword ptr [ebp + 038h], eax
lea eax, [ebp + 03Ch]
push ebx
fstp dword ptr [ebp + 04Ch]
mov dword ptr [ebp + 01Ch], ecx
mov dword ptr [ebp + 06Ch], ecx
mov dword ptr [esi], esi
mov dword ptr [ebp + 030h], esi
mov dword ptr [eax], eax
mov dword ptr [ebp + 040h], eax
call near ptr _Z17RwStreamFindChunkP8RwStreamjPjS1_
add esp, 018h
test eax, eax
jne short loc_762c24
push ebp
call near ptr _Z14RpWorldDestroyP7RpWorld
add esp, 4
xor eax, eax
pop edi
pop esi
pop ebp
pop ebx
add esp, 08Ch
ret
loc_762c24:
mov eax, dword ptr [esp + 018h]
cmp eax, 034000h
jb near ptr loc_762ebe
cmp eax, 036003h
ja near ptr loc_762ebe
lea eax, [ebp + 010h]
push eax
push ebx
call near ptr __rpMaterialListStreamRead
add esp, 8
test eax, eax
jne short loc_762c65
push ebp
call near ptr _Z14RpWorldDestroyP7RpWorld
add esp, 4
xor eax, eax
pop edi
pop esi
pop ebp
pop ebx
add esp, 08Ch
ret
loc_762c65:
mov eax, dword ptr [esp + 028h]
test eax, eax
lea eax, [esp + 018h]
push eax
push 0
je near ptr loc_762d16
push 9
push ebx
call near ptr _Z17RwStreamFindChunkP8RwStreamjPjS1_
add esp, 010h
test eax, eax
jne short loc_762c9d
push ebp
call near ptr _Z14RpWorldDestroyP7RpWorld
add esp, 4
xor eax, eax
pop edi
pop esi
pop ebp
pop ebx
add esp, 08Ch
ret
loc_762c9d:
mov eax, dword ptr [esp + 018h]
cmp eax, 034000h
jb short loc_762ce0
cmp eax, 036003h
ja short loc_762ce0
push edi
lea ecx, [esp + 028h]
push ebp
push ecx
push ebx
call near ptr _WorldSectorStreamRead
add esp, 010h
mov dword ptr [ebp + 01Ch], eax
test eax, eax
jne near ptr loc_762d82
push ebp
call near ptr _Z14RpWorldDestroyP7RpWorld
add esp, 4
xor eax, eax
pop edi
pop esi
pop ebp
pop ebx
add esp, 08Ch
ret
loc_762ce0:
push 080000004h
mov dword ptr [esp + 014h], 2
call near ptr _Z8_rwerroriz
lea edx, [esp + 014h]
mov dword ptr [esp + 018h], eax
push edx
call near ptr _Z10RwErrorSetP7RwError
push ebp
call near ptr _Z14RpWorldDestroyP7RpWorld
add esp, 0Ch
xor eax, eax
pop edi
pop esi
pop ebp
pop ebx
add esp, 08Ch
ret
loc_762d16:
push 0Ah
push ebx
call near ptr _Z17RwStreamFindChunkP8RwStreamjPjS1_
add esp, 010h
test eax, eax
jne short loc_762d3b
push ebp
call near ptr _Z14RpWorldDestroyP7RpWorld
add esp, 4
xor eax, eax
pop edi
pop esi
pop ebp
pop ebx
add esp, 08Ch
ret
loc_762d3b:
mov eax, dword ptr [esp + 018h]
cmp eax, 034000h
jb near ptr loc_762e88
cmp eax, 036003h
ja near ptr loc_762e88
push edi
lea ecx, [esp + 028h]
push ebp
push ecx
push ebx
call near ptr _PlaneSectorStreamRead
add esp, 010h
mov dword ptr [ebp + 01Ch], eax
test eax, eax
jne short loc_762d82
push ebp
call near ptr _Z14RpWorldDestroyP7RpWorld
add esp, 4
xor eax, eax
pop edi
pop esi
pop ebp
pop ebx
add esp, 08Ch
ret
loc_762d82:
mov dword ptr [ebp + 024h], 0
mov dword ptr [ebp + 028h], esi
cmp dword ptr [esp + 020h], 034003h
jae short loc_762da5
lea edx, [ebp + 050h]
push edx
push ebp
call near ptr __rpWorldFindBBox
add esp, 8
jmp short loc_762db3
loc_762da5:
lea edi, [ebp + 050h]
mov ecx, 6
lea esi, [esp + 050h]
rep movsd
loc_762db3:
push ebp
call near ptr __rpWorldSetupSectorBoundingBoxes
xor edi, edi
push edi
push ebp
call near ptr _RpWorldSetSectorRenderCallBack
mov eax, dword ptr [ebp + 014h]
add esp, 0Ch
xor esi, esi
cmp eax, edi
jle short loc_762dec
loc_762dce:
mov eax, dword ptr [ebp + 010h]
mov eax, dword ptr [eax + esi*4]
mov ecx, dword ptr [eax]
cmp ecx, edi
je short loc_762de4
push ecx
push eax
call near ptr _Z20RpMaterialSetTextureP10RpMaterialP9RwTexture
add esp, 8
loc_762de4:
mov eax, dword ptr [ebp + 014h]
inc esi
cmp esi, eax
jl short loc_762dce
loc_762dec:
push ebp
push offset _worldTKList
call near ptr _Z27_rwPluginRegistryInitObjectPK16RwPluginRegistryPv
push ebp
push ebx
push offset _worldTKList
mov dword ptr ds:[unk_c94c18], edi
mov dword ptr ds:[unk_c94c14], edi
call near ptr __rwPluginRegistryReadDataChunks
add esp, 014h
test eax, eax
jne short loc_762e39
push ebp
call near ptr __rpWorldUnregisterWorld
mov ecx, dword ptr ds:[_RwEngineInstance]
push ebp
call dword ptr [ecx + 0138h]
add esp, 8
xor eax, eax
pop edi
pop esi
pop ebp
pop ebx
add esp, 08Ch
ret
loc_762e39:
mov eax, dword ptr ds:[unk_c94c18]
cmp eax, edi
je short loc_762e58
mov edx, dword ptr ds:[unk_c94c14]
push edx
push ebp
push eax
push offset _worldTKList
call near ptr __rwPluginRegistryInvokeRights
add esp, 010h
loc_762e58:
push ebp
call near ptr _RpWorldUnlock
add esp, 4
test eax, eax
jne short loc_762e7b
push ebp
call near ptr _Z14RpWorldDestroyP7RpWorld
add esp, 4
xor eax, eax
pop edi
pop esi
pop ebp
pop ebx
add esp, 08Ch
ret
loc_762e7b:
pop edi
mov eax, ebp
pop esi
pop ebp
pop ebx
add esp, 08Ch
ret
loc_762e88:
push 080000004h
mov dword ptr [esp + 014h], 2
call near ptr _Z8_rwerroriz
mov dword ptr [esp + 018h], eax
lea eax, [esp + 014h]
push eax
call near ptr _Z10RwErrorSetP7RwError
push ebp
call near ptr _Z14RpWorldDestroyP7RpWorld
add esp, 0Ch
xor eax, eax
pop edi
pop esi
pop ebp
pop ebx
add esp, 08Ch
ret
loc_762ebe:
push 080000004h
mov dword ptr [esp + 014h], 2
call near ptr _Z8_rwerroriz
lea ecx, [esp + 014h]
mov dword ptr [esp + 018h], eax
push ecx
call near ptr _Z10RwErrorSetP7RwError
push ebp
call near ptr _Z14RpWorldDestroyP7RpWorld
add esp, 0Ch
xor eax, eax
pop edi
pop esi
pop ebp
pop ebx
add esp, 08Ch
ret
loc_762ef4:
push 080000004h
mov dword ptr [esp + 014h], 2
call near ptr _Z8_rwerroriz
lea edx, [esp + 014h]
mov dword ptr [esp + 018h], eax
push edx
loc_762f0f:
call near ptr _Z10RwErrorSetP7RwError
add esp, 8
loc_762f17:
pop edi
pop esi
pop ebp
xor eax, eax
pop ebx
add esp, 08Ch
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
