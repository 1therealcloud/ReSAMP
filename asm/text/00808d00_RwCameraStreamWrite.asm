.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _Z13RwStreamWriteP8RwStreamPKvj:near
extern __rwPluginRegistryGetSize:near
extern __rwPluginRegistryWriteDataChunks:near
extern __rwStreamWriteVersionedChunkHeader:near
extern _cameraTKList:byte
public _RwCameraStreamWrite
public loc_808d3b
public loc_808d5c
public loc_808db7
.text segment byte public use32 'CODE'
_RwCameraStreamWrite:
sub esp, 020h
push esi
mov esi, dword ptr [esp + 028h]
push edi
push esi
push offset _cameraTKList
call near ptr __rwPluginRegistryGetSize
mov edi, dword ptr [esp + 038h]
add eax, 038h
push 0FFFFh
push 036003h
push eax
push 5
push edi
call near ptr __rwStreamWriteVersionedChunkHeader
add esp, 01Ch
test eax, eax
jne short loc_808d3b
pop edi
pop esi
add esp, 020h
ret
loc_808d3b:
push 0FFFFh
push 036003h
push 020h
push 1
push edi
call near ptr __rwStreamWriteVersionedChunkHeader
add esp, 014h
test eax, eax
jne short loc_808d5c
pop edi
pop esi
add esp, 020h
ret
loc_808d5c:
fld dword ptr [esi + 080h]
mov edx, dword ptr [esi + 078h]
mov eax, dword ptr [esi + 068h]
mov ecx, dword ptr [esi + 06Ch]
mov dword ptr [esp + 010h], edx
fstp dword ptr [esp + 018h]
fld dword ptr [esi + 084h]
fstp dword ptr [esp + 01Ch]
fld dword ptr [esi + 088h]
lea edx, [esp + 8]
mov dword ptr [esp + 8], eax
mov eax, dword ptr [esi + 07Ch]
mov dword ptr [esp + 0Ch], ecx
mov ecx, dword ptr [esi + 014h]
push 020h
push edx
push edi
fstp dword ptr [esp + 02Ch]
mov dword ptr [esp + 020h], eax
mov dword ptr [esp + 030h], ecx
call near ptr _Z13RwStreamWriteP8RwStreamPKvj
add esp, 0Ch
test eax, eax
jne short loc_808db7
pop edi
pop esi
add esp, 020h
ret
loc_808db7:
push esi
push edi
push offset _cameraTKList
call near ptr __rwPluginRegistryWriteDataChunks
add esp, 0Ch
neg eax
sbb eax, eax
pop edi
and eax, esi
pop esi
add esp, 020h
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
