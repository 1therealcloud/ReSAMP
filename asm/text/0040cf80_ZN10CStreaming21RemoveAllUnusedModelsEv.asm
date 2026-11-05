.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN10CModelInfo16ms_modelInfoPtrsE:byte
extern _ZN10CStreaming11RemoveModelEi:near
extern _ZN10CStreaming19RemoveLoadedVehicleEv:near
extern unk_8e9ae6:byte
public _ZN10CStreaming21RemoveAllUnusedModelsEv
public loc_40cf87
public loc_40cf9c
public loc_40cfbc
.text segment byte public use32 'CODE'
_ZN10CStreaming21RemoveAllUnusedModelsEv:
push esi
push edi
mov esi, 032h
loc_40cf87:
call near ptr _ZN10CStreaming19RemoveLoadedVehicleEv
dec esi
jne short loc_40cf87
mov esi, 03E8h
mov edi, offset unk_8e9ae6
lea esp, [esp]
loc_40cf9c:
cmp byte ptr [edi + 0Ah], 1
jne short loc_40cfbc
mov eax, dword ptr [esi*4 + _ZN10CModelInfo16ms_modelInfoPtrsE]
cmp word ptr [eax + 8], 0
jne short loc_40cfbc
push esi
call near ptr _ZN10CStreaming11RemoveModelEi
add esp, 4
mov byte ptr [edi], 0
loc_40cfbc:
inc esi
add edi, 014h
cmp esi, 04E20h
jl short loc_40cf9c
pop edi
pop esi
ret
db 0FFh,0FFh,0EBh,0B7h,090h
.text ends
end
