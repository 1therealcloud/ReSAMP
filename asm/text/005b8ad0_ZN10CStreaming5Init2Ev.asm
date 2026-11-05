.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern CStreaming__ms_memoryUsed:byte
extern _ZN10CDirectoryC2Ei:near
extern _ZN10CMemoryMgr11MallocAlignEjj:near
extern _ZN10CModelInfo16ms_modelInfoPtrsE:byte
extern _ZN10CStreaming10ms_channelE:byte
extern _ZN10CStreaming15LoadCdDirectoryEv:near
extern _ZN10CStreaming15ms_channelErrorE:byte
extern _ZN10CStreaming16ms_aInfoForModelE:byte
extern _ZN10CStreaming17ms_bIsInitialisedE:byte
extern _ZN10CStreaming17ms_vehiclesLoadedE:byte
extern _ZN10CStreaming18ms_memoryAvailableE:byte
extern _ZN10CStreaming19ms_bLoadingBigModelE:byte
extern _ZN10CStreaming19ms_disableStreamingE:byte
extern _ZN10CStreaming19ms_pExtraObjectsDirE:byte
extern _ZN10CStreaming19ms_pStreamingBufferE:byte
extern _ZN10CStreaming20ms_pEndRequestedListE:byte
extern _ZN10CStreaming20ms_rwObjectInstancesE:byte
extern _ZN10CStreaming22ms_pStartRequestedListE:byte
extern _ZN10CStreaming22ms_streamingBufferSizeE:byte
extern _ZN10CStreaming24desiredNumVehiclesLoadedE:byte
extern _ZN10CStreaming26ms_bEnableRequestListPurgeE:byte
extern _ZN11CTheScripts15StreamedScriptsE:byte
extern _ZN14CStreamingInfo13ms_pArrayBaseE:byte
extern _ZN14CStreamingInfo4InitEv:near
extern _ZN15CLoadedCarGroup5ClearEv:near
extern _ZN16CStreamedScripts10InitialiseEv:near
extern _ZN9CTxdStore11ms_pTxdPoolE:byte
extern _Znaj:near
extern _Znwj:near
extern _eh_handler_5b8ad0:near
extern unk_8e4af8:byte
extern unk_8e4b38:byte
extern unk_8e4b78:byte
extern unk_8e4b94:byte
extern unk_8e4b98:byte
extern unk_8e4b9c:byte
extern unk_8e4b9d:byte
extern unk_8e4ba0:byte
extern unk_8e4ba4:byte
extern unk_8e4bac:byte
extern unk_8e4bb0:byte
extern unk_8e4bb8:byte
extern unk_8e4c00:byte
extern unk_8e4c20:byte
extern unk_8e4c5c:byte
extern unk_8e4c60:byte
extern unk_8e4cb0:byte
extern unk_8e4cc6:byte
extern unk_8e6a08:byte
extern unk_8e6a1c:byte
extern unk_8e6a30:byte
extern unk_8e6a44:byte
extern unk_8e6a58:byte
extern unk_8e6a6c:byte
extern unk_8e6a80:byte
extern unk_8e6a94:byte
extern unk_946746:byte
extern unk_946764:byte
extern unk_965460:byte
extern unk_965462:byte
extern unk_965474:byte
extern unk_965476:byte
extern unk_965488:byte
extern unk_96548a:byte
extern unk_96549c:byte
extern unk_96549e:byte
extern unk_9654f8:byte
extern unk_9654fc:byte
extern unk_965500:byte
extern unk_965508:byte
extern unk_965510:byte
extern unk_965514:byte
extern unk_965518:byte
extern unk_965520:byte
public _ZN10CStreaming5Init2Ev
public loc_5b8af0
public loc_5b8c04
public loc_5b8c24
public loc_5b8c49
public loc_5b8c70
public loc_5b8c8a
public loc_5b8ca4
public loc_5b8cbf
public loc_5b8cd8
public loc_5b8cf3
public loc_5b8d0e
public loc_5b8d29
public loc_5b8d44
public loc_5b8d62
public loc_5b8d80
public loc_5b8ded
public loc_5b8def
public loc_5b8e2f
public loc_5b8eb5
.text segment byte public use32 'CODE'
_ZN10CStreaming5Init2Ev:
push -1
push offset _eh_handler_5b8ad0
mov eax, dword ptr fs:[0]
push eax
mov dword ptr fs:[0], esp
push ecx
push esi
mov esi, offset _ZN10CStreaming16ms_aInfoForModelE
db 08Dh,064h,024h,00h ; lea esp, [esp]
loc_5b8af0:
mov ecx, esi
call near ptr _ZN14CStreamingInfo4InitEv
add esi, 014h
cmp esi, offset _ZN10CStreaming19ms_disableStreamingE
jl short loc_5b8af0
or ecx, 0FFFFFFFFh
push ebp
xor ebp, ebp
mov dword ptr ds:[_ZN14CStreamingInfo13ms_pArrayBaseE], offset _ZN10CStreaming16ms_aInfoForModelE
mov dword ptr ds:[unk_8e4c60], offset unk_965460
mov dword ptr ds:[unk_8e4c5c], offset unk_965474
mov dword ptr ds:[_ZN10CStreaming22ms_pStartRequestedListE], offset unk_965488
mov dword ptr ds:[_ZN10CStreaming20ms_pEndRequestedListE], offset unk_96549c
mov word ptr ds:[unk_965460], 066C9h
mov word ptr ds:[unk_965462], cx
mov word ptr ds:[unk_965474], cx
mov word ptr ds:[unk_965476], 066C8h
mov word ptr ds:[unk_965488], 066CBh
mov word ptr ds:[unk_96548a], cx
mov word ptr ds:[unk_96549c], cx
mov word ptr ds:[unk_96549e], 066CAh
mov dword ptr ds:[unk_8e4b98], ebp
mov dword ptr ds:[unk_8e4b94], ebp
mov byte ptr ds:[unk_8e6a08], 1
mov byte ptr ds:[unk_8e6a1c], 1
mov byte ptr ds:[unk_8e6a30], 1
mov byte ptr ds:[unk_8e6a44], 1
mov byte ptr ds:[unk_8e6a58], 1
mov byte ptr ds:[unk_8e6a6c], 1
mov byte ptr ds:[unk_8e6a80], 1
mov byte ptr ds:[unk_8e6a94], 1
mov dword ptr ds:[_ZN10CStreaming22ms_streamingBufferSizeE], ebp
mov byte ptr ds:[_ZN10CStreaming19ms_disableStreamingE], 0
mov dword ptr ds:[CStreaming__ms_memoryUsed], ebp
mov dword ptr ds:[_ZN10CStreaming15ms_channelErrorE], ecx
mov byte ptr ds:[_ZN10CStreaming19ms_bLoadingBigModelE], 0
mov byte ptr ds:[_ZN10CStreaming26ms_bEnableRequestListPurgeE], 1
mov byte ptr ds:[unk_8e4b9d], 0
mov byte ptr ds:[unk_8e4b9c], 0
mov dword ptr ds:[_ZN10CStreaming10ms_channelE], ebp
mov dword ptr ds:[unk_8e4b78], ebp
mov eax, offset unk_8e4af8
loc_5b8c04:
mov dword ptr [eax - 098h], ecx
mov dword ptr [eax], ecx
add eax, 4
cmp eax, offset unk_8e4b38
jl short loc_5b8c04
push ebx
push edi
mov edi, offset _ZN10CModelInfo16ms_modelInfoPtrsE
mov esi, offset unk_8e4cc6
mov bl, 0FFh
loc_5b8c24:
mov ecx, dword ptr [edi]
cmp ecx, ebp
je short loc_5b8c49
cmp dword ptr [ecx + 01Ch], ebp
je short loc_5b8c49
mov eax, dword ptr [ecx]
call dword ptr [eax + 4]
mov byte ptr [esi], 0
mov dl, byte ptr [esi]
or dl, 2
cmp eax, ebp
mov byte ptr [esi], dl
mov byte ptr [esi + 0Ah], 1
je short loc_5b8c49
mov byte ptr [eax + 0Ch], bl
loc_5b8c49:
add esi, 014h
add edi, 4
cmp esi, offset unk_946746
jl short loc_5b8c24
mov eax, dword ptr ds:[_ZN9CTxdStore11ms_pTxdPoolE]
xor esi, esi
mov ecx, 024h
mov edi, offset unk_946764
mov bl, 080h
db 08Dh,09Bh,00h,00h,00h,00h ; lea ebx, [ebx]
loc_5b8c70:
mov edx, dword ptr [eax + 4]
test byte ptr [esi + edx*1], bl
jne short loc_5b8c8a
mov edx, dword ptr [eax]
lea edx, [ecx + edx*1 - 024h]
cmp edx, ebp
je short loc_5b8c8a
cmp dword ptr [edx], ebp
je short loc_5b8c8a
mov byte ptr [edi - 014h], 1
loc_5b8c8a:
mov edx, dword ptr [eax + 4]
test byte ptr [edx + esi*1 + 1], bl
jne short loc_5b8ca4
mov edx, dword ptr [eax]
lea edx, [ecx + edx*1 - 018h]
cmp edx, ebp
je short loc_5b8ca4
cmp dword ptr [edx], ebp
je short loc_5b8ca4
mov byte ptr [edi], 1
loc_5b8ca4:
mov edx, dword ptr [eax + 4]
test byte ptr [edx + esi*1 + 2], bl
jne short loc_5b8cbf
mov edx, dword ptr [eax]
lea edx, [ecx + edx*1 - 0Ch]
cmp edx, ebp
je short loc_5b8cbf
cmp dword ptr [edx], ebp
je short loc_5b8cbf
mov byte ptr [edi + 014h], 1
loc_5b8cbf:
mov edx, dword ptr [eax + 4]
test byte ptr [edx + esi*1 + 3], bl
jne short loc_5b8cd8
mov edx, dword ptr [eax]
add edx, ecx
cmp edx, ebp
je short loc_5b8cd8
cmp dword ptr [edx], ebp
je short loc_5b8cd8
mov byte ptr [edi + 028h], 1
loc_5b8cd8:
mov edx, dword ptr [eax + 4]
test byte ptr [edx + esi*1 + 4], bl
jne short loc_5b8cf3
mov edx, dword ptr [eax]
lea edx, [ecx + edx*1 + 0Ch]
cmp edx, ebp
je short loc_5b8cf3
cmp dword ptr [edx], ebp
je short loc_5b8cf3
mov byte ptr [edi + 03Ch], 1
loc_5b8cf3:
mov edx, dword ptr [eax + 4]
test byte ptr [edx + esi*1 + 5], bl
jne short loc_5b8d0e
mov edx, dword ptr [eax]
lea edx, [ecx + edx*1 + 018h]
cmp edx, ebp
je short loc_5b8d0e
cmp dword ptr [edx], ebp
je short loc_5b8d0e
mov byte ptr [edi + 050h], 1
loc_5b8d0e:
mov edx, dword ptr [eax + 4]
test byte ptr [edx + esi*1 + 6], bl
jne short loc_5b8d29
mov edx, dword ptr [eax]
lea edx, [ecx + edx*1 + 024h]
cmp edx, ebp
je short loc_5b8d29
cmp dword ptr [edx], ebp
je short loc_5b8d29
mov byte ptr [edi + 064h], 1
loc_5b8d29:
mov edx, dword ptr [eax + 4]
test byte ptr [edx + esi*1 + 7], bl
jne short loc_5b8d44
mov edx, dword ptr [eax]
lea edx, [ecx + edx*1 + 030h]
cmp edx, ebp
je short loc_5b8d44
cmp dword ptr [edx], ebp
je short loc_5b8d44
mov byte ptr [edi + 078h], 1
loc_5b8d44:
mov edx, dword ptr [eax + 4]
test byte ptr [edx + esi*1 + 8], bl
jne short loc_5b8d62
mov edx, dword ptr [eax]
lea edx, [ecx + edx*1 + 03Ch]
cmp edx, ebp
je short loc_5b8d62
cmp dword ptr [edx], ebp
je short loc_5b8d62
mov byte ptr [edi + 08Ch], 1
loc_5b8d62:
mov edx, dword ptr [eax + 4]
test byte ptr [edx + esi*1 + 9], bl
jne short loc_5b8d80
mov edx, dword ptr [eax]
lea edx, [ecx + edx*1 + 048h]
cmp edx, ebp
je short loc_5b8d80
cmp dword ptr [edx], ebp
je short loc_5b8d80
mov byte ptr [edi + 0A0h], 1
loc_5b8d80:
add ecx, 078h
add esi, 0Ah
add edi, 0C8h
cmp ecx, 0EA84h
jl near ptr loc_5b8c70
mov ecx, offset _ZN10CStreaming17ms_vehiclesLoadedE
call near ptr _ZN15CLoadedCarGroup5ClearEv
or esi, 0FFFFFFFFh
mov eax, esi
mov ecx, 8
mov edi, offset unk_8e4c00
rep stosd
xor eax, eax
mov ecx, 012h
mov edi, offset unk_8e4bb8
push 010h
mov dword ptr ds:[unk_8e4bb0], ebp
rep stosd
call near ptr _Znwj
add esp, 4
mov dword ptr [esp + 010h], eax
cmp eax, ebp
pop edi
mov dword ptr [esp + 018h], ebp
pop ebx
je short loc_5b8ded
push 0226h
mov ecx, eax
call near ptr _ZN10CDirectoryC2Ei
jmp short loc_5b8def
loc_5b8ded:
xor eax, eax
loc_5b8def:
mov ecx, offset _ZN11CTheScripts15StreamedScriptsE
mov dword ptr [esp + 014h], esi
mov dword ptr ds:[_ZN10CStreaming19ms_pExtraObjectsDirE], eax
mov dword ptr ds:[unk_8e4c20], esi
mov word ptr ds:[unk_8e4bac], bp
mov dword ptr ds:[unk_8e4ba4], esi
mov dword ptr ds:[unk_8e4ba0], ebp
call near ptr _ZN16CStreamedScripts10InitialiseEv
call near ptr _ZN10CStreaming15LoadCdDirectoryEv
mov eax, dword ptr ds:[_ZN10CStreaming22ms_streamingBufferSizeE]
test al, 1
je short loc_5b8e2f
inc eax
mov dword ptr ds:[_ZN10CStreaming22ms_streamingBufferSizeE], eax
loc_5b8e2f:
push ebp
shl eax, 0Bh
push 0800h
push eax
call near ptr _ZN10CMemoryMgr11MallocAlignEjj
mov ecx, eax
mov eax, dword ptr ds:[_ZN10CStreaming22ms_streamingBufferSizeE]
cdq
sub eax, edx
sar eax, 1
mov dword ptr ds:[_ZN10CStreaming22ms_streamingBufferSizeE], eax
shl eax, 0Bh
add eax, ecx
push 02EE0h
mov dword ptr ds:[_ZN10CStreaming19ms_pStreamingBufferE], ecx
mov dword ptr ds:[unk_8e4cb0], eax
mov dword ptr ds:[_ZN10CStreaming18ms_memoryAvailableE], 03200000h
mov dword ptr ds:[_ZN10CStreaming24desiredNumVehiclesLoadedE], 016h
call near ptr _Znaj
add esp, 010h
mov edx, offset unk_965514
mov esi, offset unk_965508
mov dword ptr ds:[unk_965520], eax
mov dword ptr ds:[unk_9654f8], offset unk_9654fc
mov dword ptr ds:[unk_965500], offset _ZN10CStreaming20ms_rwObjectInstancesE
mov dword ptr ds:[unk_965510], edx
mov dword ptr ds:[unk_965518], esi
mov ecx, 02EE0h
pop ebp
loc_5b8eb5:
mov eax, dword ptr ds:[unk_965520]
sub ecx, 0Ch
lea eax, [ecx + eax*1]
mov dword ptr [eax + 8], edx
mov edx, dword ptr ds:[unk_965510]
mov dword ptr [edx + 4], eax
mov edx, eax
mov dword ptr [eax + 4], esi
mov dword ptr ds:[unk_965510], edx
jne short loc_5b8eb5
mov ecx, dword ptr [esp + 8]
mov dword ptr ds:[_ZN10CStreaming17ms_bIsInitialisedE], 1
pop esi
mov dword ptr fs:[0], ecx
add esp, 010h
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
