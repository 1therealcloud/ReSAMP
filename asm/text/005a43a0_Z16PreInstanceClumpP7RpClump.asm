.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern Camera:byte
extern _AtomicInstanceCB:near
extern _Z12RwFrameScaleP7RwFramePK5RwV3d15RwOpCombineType:near
extern _Z12RwStreamOpen12RwStreamType18RwStreamAccessTypePKv:near
extern _Z13RwStreamCloseP8RwStreamPv:near
extern _Z14RpClumpDestroyP7RpClump:near
extern _Z17RpClumpStreamReadP8RwStream:near
extern _Z17RwCameraEndUpdateP8RwCamera:near
extern _Z17RwStreamFindChunkP8RwStreamjPjS1_:near
extern _Z18RpClumpStreamWriteP7RpClumpP8RwStream:near
extern _Z19RwCameraBeginUpdateP8RwCamera:near
extern _Z20RpClumpForAllAtomicsP7RpClumpPFP8RpAtomicS2_PvES3_:near
extern _ZN10CStreaming13FlushChannelsEv:near
extern _ZN10CStreaming19ms_pStreamingBufferE:byte
extern _ZN10CStreaming22ms_streamingBufferSizeE:byte
public _Z16PreInstanceClumpP7RpClump
public loc_5a4444
public loc_5a447f
public loc_5a448a
.text segment byte public use32 'CODE'
_Z16PreInstanceClumpP7RpClump:
sub esp, 014h
push esi
push edi
mov edi, dword ptr [esp + 020h]
mov esi, dword ptr [edi + 4]
call near ptr _ZN10CStreaming13FlushChannelsEv
push 0
lea eax, [esp + 014h]
push eax
push esi
mov dword ptr [esp + 01Ch], 0
mov dword ptr [esp + 020h], 0
mov dword ptr [esp + 024h], 0
call near ptr _Z12RwFrameScaleP7RwFramePK5RwV3d15RwOpCombineType
mov ecx, dword ptr ds:[Camera]
push ecx
call near ptr _Z19RwCameraBeginUpdateP8RwCamera
push 0
push offset _AtomicInstanceCB
push edi
call near ptr _Z20RpClumpForAllAtomicsP7RpClumpPFP8RpAtomicS2_PvES3_
mov edx, dword ptr ds:[Camera]
push edx
call near ptr _Z17RwCameraEndUpdateP8RwCamera
mov ecx, dword ptr ds:[_ZN10CStreaming22ms_streamingBufferSizeE]
mov eax, dword ptr ds:[_ZN10CStreaming19ms_pStreamingBufferE]
lea edx, [esp + 028h]
push edx
shl ecx, 0Ch
push 3
push 3
mov dword ptr [esp + 034h], eax
mov dword ptr [esp + 038h], ecx
call near ptr _Z12RwStreamOpen12RwStreamType18RwStreamAccessTypePKv
mov esi, eax
add esp, 02Ch
test esi, esi
je short loc_5a4444
push esi
push edi
mov dword ptr [esi + 0Ch], 0
call near ptr _Z18RpClumpStreamWriteP7RpClumpP8RwStream
lea eax, [esp + 010h]
push eax
push esi
call near ptr _Z13RwStreamCloseP8RwStreamPv
add esp, 010h
loc_5a4444:
push edi
call near ptr _Z14RpClumpDestroyP7RpClump
lea ecx, [esp + 0Ch]
push ecx
push 1
push 3
xor edi, edi
call near ptr _Z12RwStreamOpen12RwStreamType18RwStreamAccessTypePKv
mov esi, eax
add esp, 010h
test esi, esi
je short loc_5a448a
push edi
push edi
push 010h
push esi
call near ptr _Z17RwStreamFindChunkP8RwStreamjPjS1_
add esp, 010h
test eax, eax
je short loc_5a447f
push esi
call near ptr _Z17RpClumpStreamReadP8RwStream
add esp, 4
mov edi, eax
loc_5a447f:
push 0
push esi
call near ptr _Z13RwStreamCloseP8RwStreamPv
add esp, 8
loc_5a448a:
mov eax, edi
pop edi
pop esi
add esp, 014h
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
