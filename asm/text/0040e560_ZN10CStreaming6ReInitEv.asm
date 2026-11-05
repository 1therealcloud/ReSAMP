.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN10CModelInfo16ms_modelInfoPtrsE:byte
extern _ZN10CStreaming11RemoveModelEi:near
extern _ZN10CStreaming16FlushRequestListEv:near
extern _ZN10CStreaming18DeleteAllRwObjectsEv:near
extern _ZN10CStreaming19ms_disableStreamingE:byte
extern _ZN10CStreaming21RemoveAllUnusedModelsEv:near
extern _ZN10CStreaming28SetMissionDoesntRequireModelEi:near
extern _ZN11CTheScripts15StreamedScriptsE:byte
extern _ZN16CStreamedScripts12ReInitialiseEv:near
extern _ZN7CKeyGen15GetUppercaseKeyEPKc:near
extern _disablePoliceBikes:byte
extern bCopBikeLoaded:byte
extern gta_empty_string:byte
extern unk_8e4c20:byte
extern unk_8e4cc6:byte
extern unk_9654b6:byte
extern unk_9654bc:byte
extern unk_9654c0:byte
public _ZN10CStreaming6ReInitEv
public loc_40e585
public loc_40e593
public loc_40e5a1
public loc_40e5e3
public loc_40e610
public loc_40e640
.text segment byte public use32 'CODE'
_ZN10CStreaming6ReInitEv:
push ebx
push esi
push edi
mov ecx, offset _ZN11CTheScripts15StreamedScriptsE
call near ptr _ZN16CStreamedScripts12ReInitialiseEv
call near ptr _ZN10CStreaming16FlushRequestListEv
call near ptr _ZN10CStreaming18DeleteAllRwObjectsEv
call near ptr _ZN10CStreaming21RemoveAllUnusedModelsEv
xor ebx, ebx
xor edi, edi
mov esi, offset unk_8e4cc6
loc_40e585:
test byte ptr [esi], 4
je short loc_40e593
push edi
call near ptr _ZN10CStreaming28SetMissionDoesntRequireModelEi
add esp, 4
loc_40e593:
add esi, 014h
inc edi
cmp esi, offset unk_9654b6
jl short loc_40e585
xor esi, esi
loc_40e5a1:
lea eax, [esi + 06676h]
push eax
call near ptr _ZN10CStreaming11RemoveModelEi
add esp, 4
inc esi
cmp esi, 052h
jl short loc_40e5a1
mov byte ptr ds:[_ZN10CStreaming19ms_disableStreamingE], bl
mov dword ptr ds:[unk_8e4c20], 0FFFFFFFFh
mov byte ptr ds:[unk_9654bc], bl
mov byte ptr ds:[bCopBikeLoaded], bl
mov byte ptr ds:[_disablePoliceBikes], bl
mov dword ptr ds:[unk_9654c0], ebx
mov esi, 0122h
loc_40e5e3:
push esi
call near ptr _ZN10CStreaming11RemoveModelEi
mov edi, dword ptr [esi*4 + _ZN10CModelInfo16ms_modelInfoPtrsE]
push offset gta_empty_string
call near ptr _ZN7CKeyGen15GetUppercaseKeyEPKc
add esp, 8
inc esi
cmp esi, 012Bh
mov dword ptr [edi + 4], eax
jle short loc_40e5e3
mov esi, 0180h
mov edi, edi
loc_40e610:
push esi
call near ptr _ZN10CStreaming11RemoveModelEi
mov edi, dword ptr [esi*4 + _ZN10CModelInfo16ms_modelInfoPtrsE]
push offset gta_empty_string
call near ptr _ZN7CKeyGen15GetUppercaseKeyEPKc
add esp, 8
inc esi
cmp esi, 0189h
mov dword ptr [edi + 4], eax
jle short loc_40e610
mov esi, 012Ch
jmp short loc_40e640
nop
nop
nop
loc_40e640:
push esi
call near ptr _ZN10CStreaming11RemoveModelEi
mov edi, dword ptr [esi*4 + _ZN10CModelInfo16ms_modelInfoPtrsE]
push offset gta_empty_string
call near ptr _ZN7CKeyGen15GetUppercaseKeyEPKc
add esp, 8
inc esi
cmp esi, 013Fh
mov dword ptr [edi + 4], eax
jle short loc_40e640
pop edi
pop esi
pop ebx
ret
db 090h,090h,090h,090h,090h,090h
.text ends
end
