.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN10CModelInfo16ms_modelInfoPtrsE:byte
extern _ZN10CStreaming19SetModelIsDeletableEi:near
extern _ZN9CPopCycle15m_pCurrZoneInfoE:byte
extern sub_610150:near
extern unk_8e4bb0:byte
extern unk_8e4c00:byte
extern unk_8e4c20:byte
public _ZN10CStreaming28RemoveInappropriatePedModelsEv
public loc_40b3b0
public loc_40b3f7
public loc_40b404
public loc_40b431
.text segment byte public use32 'CODE'
_ZN10CStreaming28RemoveInappropriatePedModelsEv:
mov eax, dword ptr ds:[_ZN9CPopCycle15m_pCurrZoneInfoE]
test eax, eax
push esi
mov esi, offset unk_8e4c00
je short loc_40b404
nop
loc_40b3b0:
mov eax, dword ptr [esi]
test eax, eax
jl short loc_40b3f7
push eax
call near ptr sub_610150
add esp, 4
test al, al
jne short loc_40b3f7
mov eax, dword ptr [esi]
push eax
call near ptr _ZN10CStreaming19SetModelIsDeletableEi
mov ecx, dword ptr [esi]
mov edx, dword ptr [ecx*4 + _ZN10CModelInfo16ms_modelInfoPtrsE]
movsx eax, word ptr [edx + 0Ah]
add eax, 04E20h
push eax
call near ptr _ZN10CStreaming19SetModelIsDeletableEi
mov eax, dword ptr ds:[unk_8e4bb0]
add esp, 8
dec eax
mov dword ptr [esi], 0FFFFFFFFh
mov dword ptr ds:[unk_8e4bb0], eax
loc_40b3f7:
add esi, 4
cmp esi, offset unk_8e4c20
jl short loc_40b3b0
pop esi
ret
loc_40b404:
mov eax, dword ptr [esi]
test eax, eax
jl short loc_40b431
push eax
call near ptr _ZN10CStreaming19SetModelIsDeletableEi
mov ecx, dword ptr [esi]
mov edx, dword ptr [ecx*4 + _ZN10CModelInfo16ms_modelInfoPtrsE]
movsx eax, word ptr [edx + 0Ah]
add eax, 04E20h
push eax
call near ptr _ZN10CStreaming19SetModelIsDeletableEi
add esp, 8
mov dword ptr [esi], 0FFFFFFFFh
loc_40b431:
add esi, 4
cmp esi, offset unk_8e4c20
jl short loc_40b404
mov dword ptr ds:[unk_8e4bb0], 0
pop esi
ret
db 090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
