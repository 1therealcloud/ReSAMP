.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _RwCameraSetViewOffset:near
extern _Z10RwErrorSetP7RwError:near
extern _Z12RwStreamReadP8RwStreamPvj:near
extern _Z14RwCameraCreatev:near
extern _Z17RwStreamFindChunkP8RwStreamjPjS1_:near
extern _Z21RwCameraSetProjectionP8RwCamera18RwCameraProjection:near
extern _Z21RwCameraSetViewWindowP8RwCameraPK5RwV2d:near
extern _Z23RwCameraSetFarClipPlaneP8RwCameraf:near
extern _Z24RwCameraSetNearClipPlaneP8RwCameraf:near
extern _Z8_rwerroriz:near
extern __rwPluginRegistryReadDataChunks:near
extern _cameraTKList:byte
public _RwCameraStreamRead
public loc_808ebc
public loc_808edf
.text segment byte public use32 'CODE'
_RwCameraStreamRead:
sub esp, 02Ch
db 08Dh,044h,024h,00h ; lea eax, [esp]
lea ecx, [esp + 030h]
push ebx
mov ebx, dword ptr [esp + 034h]
push esi
push eax
push ecx
push 1
push ebx
call near ptr _Z17RwStreamFindChunkP8RwStreamjPjS1_
add esp, 010h
test eax, eax
je near ptr loc_808edf
mov eax, dword ptr [esp + 8]
cmp eax, 034000h
jb near ptr loc_808ebc
cmp eax, 036003h
ja near ptr loc_808ebc
mov edx, dword ptr [esp + 038h]
push edi
mov ecx, 8
xor eax, eax
lea edi, [esp + 018h]
push edx
rep stosd
lea eax, [esp + 01Ch]
push eax
push ebx
call near ptr _Z12RwStreamReadP8RwStreamPvj
mov ecx, dword ptr [esp + 048h]
add esp, 0Ch
cmp eax, ecx
pop edi
jne near ptr loc_808edf
call near ptr _Z14RwCameraCreatev
mov esi, eax
test esi, esi
je near ptr loc_808edf
push esi
push ebx
push offset _cameraTKList
call near ptr __rwPluginRegistryReadDataChunks
add esp, 0Ch
test eax, eax
je short loc_808edf
lea ecx, [esp + 014h]
push ecx
push esi
call near ptr _Z21RwCameraSetViewWindowP8RwCameraPK5RwV2d
lea edx, [esp + 024h]
push edx
push esi
call near ptr _RwCameraSetViewOffset
mov eax, dword ptr [esp + 034h]
push eax
push esi
call near ptr _Z24RwCameraSetNearClipPlaneP8RwCameraf
mov ecx, dword ptr [esp + 040h]
push ecx
push esi
call near ptr _Z23RwCameraSetFarClipPlaneP8RwCameraf
mov edx, dword ptr [esp + 04Ch]
mov dword ptr [esi + 088h], edx
mov eax, dword ptr [esp + 050h]
push eax
push esi
call near ptr _Z21RwCameraSetProjectionP8RwCamera18RwCameraProjection
add esp, 028h
mov eax, esi
pop esi
pop ebx
add esp, 02Ch
ret
loc_808ebc:
push 080000004h
mov dword ptr [esp + 010h], 1
call near ptr _Z8_rwerroriz
lea ecx, [esp + 010h]
mov dword ptr [esp + 014h], eax
push ecx
call near ptr _Z10RwErrorSetP7RwError
add esp, 8
loc_808edf:
pop esi
xor eax, eax
pop ebx
add esp, 02Ch
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
