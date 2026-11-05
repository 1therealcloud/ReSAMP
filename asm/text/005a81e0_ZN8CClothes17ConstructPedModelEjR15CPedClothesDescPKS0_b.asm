.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN10CModelInfo16ms_modelInfoPtrsE:byte
extern _ZN10CStreaming22LoadAllRequestedModelsEb:near
extern _ZN14CBaseModelInfo19AddTexDictionaryRefEv:near
extern _ZN14CBaseModelInfo22RemoveTexDictionaryRefEv:near
extern _ZN15CClothesBuilder18CreateSkinnedClumpEP7RpClumpP15RwTexDictionaryR15CPedClothesDescPKS4_b:near
extern _ZN6CTimer6ResumeEv:near
extern _ZN6CTimer7SuspendEv:near
extern _ZN8CClothes23RequestMotionGroupAnimsEv:near
extern _ZN9CTxdStore11ms_pTxdPoolE:byte
public _ZN8CClothes17ConstructPedModelEjR15CPedClothesDescPKS0_b
public loc_5a820c
public loc_5a8214
public loc_5a8261
.text segment byte public use32 'CODE'
_ZN8CClothes17ConstructPedModelEjR15CPedClothesDescPKS0_b:
push esi
push edi
call near ptr _ZN6CTimer7SuspendEv
mov eax, dword ptr [esp + 0Ch]
mov esi, dword ptr [eax*4 + _ZN10CModelInfo16ms_modelInfoPtrsE]
movsx eax, word ptr [esi + 0Ah]
mov ecx, dword ptr ds:[_ZN9CTxdStore11ms_pTxdPoolE]
mov edi, dword ptr [ecx + 4]
cmp byte ptr [eax + edi*1], 0
mov edx, dword ptr [esi + 01Ch]
jns short loc_5a820c
xor eax, eax
jmp short loc_5a8214
loc_5a820c:
mov ecx, dword ptr [ecx]
lea eax, [eax + eax*2]
lea eax, [ecx + eax*4]
loc_5a8214:
mov ecx, dword ptr [esp + 018h]
mov eax, dword ptr [eax]
push ecx
mov ecx, dword ptr [esp + 018h]
push ecx
mov ecx, dword ptr [esp + 018h]
push ecx
push eax
push edx
call near ptr _ZN15CClothesBuilder18CreateSkinnedClumpEP7RpClumpP15RwTexDictionaryR15CPedClothesDescPKS4_b
mov edi, eax
add esp, 014h
test edi, edi
je short loc_5a8261
call near ptr _ZN8CClothes23RequestMotionGroupAnimsEv
mov ecx, esi
call near ptr _ZN14CBaseModelInfo19AddTexDictionaryRefEv
mov edx, dword ptr [esi]
mov ecx, esi
call dword ptr [edx + 020h]
mov eax, dword ptr [esi]
push edi
mov ecx, esi
call dword ptr [eax + 040h]
mov ecx, esi
call near ptr _ZN14CBaseModelInfo22RemoveTexDictionaryRefEv
push 1
call near ptr _ZN10CStreaming22LoadAllRequestedModelsEb
add esp, 4
loc_5a8261:
pop edi
pop esi
jmp near ptr _ZN6CTimer6ResumeEv
db 090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
