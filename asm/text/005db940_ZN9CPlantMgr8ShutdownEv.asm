.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _Z14RwFrameDestroyP7RwFrame:near
extern _Z15RpAtomicDestroyP8RpAtomic:near
extern _Z16RpAtomicSetFrameP8RpAtomicP7RwFrame:near
extern _Z16RwTextureDestroyP9RwTexture:near
extern _ZN17CPlantColEntEntry12ReleaseEntryEv:near
extern _ZN9CPlantMgr18PC_PlantModelsTab0E:byte
extern _ZN9CPlantMgr18PC_PlantModelsTab1E:byte
extern _ZN9CPlantMgr18PC_PlantModelsTab2E:byte
extern _ZN9CPlantMgr18PC_PlantModelsTab3E:byte
extern _ZN9CPlantMgr19PC_PlantTextureTab0E:byte
extern _ZN9CPlantMgr19PC_PlantTextureTab1E:byte
extern _ZN9CPlantMgr19PC_PlantTextureTab2E:byte
extern _ZN9CPlantMgr19PC_PlantTextureTab3E:byte
extern _ZN9CPlantMgr21m_CloseColEntListHeadE:byte
extern _ZN9CTxdStore11FindTxdSlotEPKc:near
extern _ZN9CTxdStore13RemoveTxdSlotEi:near
extern aGrass_pc:byte
public _ZN9CPlantMgr8ShutdownEv
public loc_5db950
public loc_5db95e
public loc_5db961
public loc_5db982
public loc_5db997
public loc_5db9b8
public loc_5db9cd
public loc_5db9ee
public loc_5dba03
public loc_5dba24
public loc_5dba39
public loc_5dba50
public loc_5dba69
public loc_5dba82
public loc_5dba9b
public loc_5dbab4
public loc_5dbad7
.text segment byte public use32 'CODE'
_ZN9CPlantMgr8ShutdownEv:
mov ecx, dword ptr ds:[_ZN9CPlantMgr21m_CloseColEntListHeadE]
push ebx
xor ebx, ebx
cmp ecx, ebx
push esi
je short loc_5db95e
mov edi, edi
loc_5db950:
mov esi, dword ptr [ecx + 0Ch]
call near ptr _ZN17CPlantColEntEntry12ReleaseEntryEv
cmp esi, ebx
mov ecx, esi
jne short loc_5db950
loc_5db95e:
xor esi, esi
push edi
loc_5db961:
mov eax, dword ptr [esi + _ZN9CPlantMgr18PC_PlantModelsTab0E]
cmp eax, ebx
je short loc_5db997
mov edi, dword ptr [eax + 4]
cmp edi, ebx
je short loc_5db982
push ebx
push eax
call near ptr _Z16RpAtomicSetFrameP8RpAtomicP7RwFrame
push edi
call near ptr _Z14RwFrameDestroyP7RwFrame
add esp, 0Ch
loc_5db982:
mov eax, dword ptr [esi + _ZN9CPlantMgr18PC_PlantModelsTab0E]
push eax
call near ptr _Z15RpAtomicDestroyP8RpAtomic
add esp, 4
mov dword ptr [esi + _ZN9CPlantMgr18PC_PlantModelsTab0E], ebx
loc_5db997:
mov eax, dword ptr [esi + _ZN9CPlantMgr18PC_PlantModelsTab1E]
cmp eax, ebx
je short loc_5db9cd
mov edi, dword ptr [eax + 4]
cmp edi, ebx
je short loc_5db9b8
push ebx
push eax
call near ptr _Z16RpAtomicSetFrameP8RpAtomicP7RwFrame
push edi
call near ptr _Z14RwFrameDestroyP7RwFrame
add esp, 0Ch
loc_5db9b8:
mov ecx, dword ptr [esi + _ZN9CPlantMgr18PC_PlantModelsTab1E]
push ecx
call near ptr _Z15RpAtomicDestroyP8RpAtomic
add esp, 4
mov dword ptr [esi + _ZN9CPlantMgr18PC_PlantModelsTab1E], ebx
loc_5db9cd:
mov eax, dword ptr [esi + _ZN9CPlantMgr18PC_PlantModelsTab2E]
cmp eax, ebx
je short loc_5dba03
mov edi, dword ptr [eax + 4]
cmp edi, ebx
je short loc_5db9ee
push ebx
push eax
call near ptr _Z16RpAtomicSetFrameP8RpAtomicP7RwFrame
push edi
call near ptr _Z14RwFrameDestroyP7RwFrame
add esp, 0Ch
loc_5db9ee:
mov edx, dword ptr [esi + _ZN9CPlantMgr18PC_PlantModelsTab2E]
push edx
call near ptr _Z15RpAtomicDestroyP8RpAtomic
add esp, 4
mov dword ptr [esi + _ZN9CPlantMgr18PC_PlantModelsTab2E], ebx
loc_5dba03:
mov eax, dword ptr [esi + _ZN9CPlantMgr18PC_PlantModelsTab3E]
cmp eax, ebx
je short loc_5dba39
mov edi, dword ptr [eax + 4]
cmp edi, ebx
je short loc_5dba24
push ebx
push eax
call near ptr _Z16RpAtomicSetFrameP8RpAtomicP7RwFrame
push edi
call near ptr _Z14RwFrameDestroyP7RwFrame
add esp, 0Ch
loc_5dba24:
mov eax, dword ptr [esi + _ZN9CPlantMgr18PC_PlantModelsTab3E]
push eax
call near ptr _Z15RpAtomicDestroyP8RpAtomic
add esp, 4
mov dword ptr [esi + _ZN9CPlantMgr18PC_PlantModelsTab3E], ebx
loc_5dba39:
add esi, 4
cmp esi, 010h
jl near ptr loc_5db961
xor esi, esi
pop edi
jmp short loc_5dba50
db 08Dh,09Bh,00h,00h,00h,00h ; lea ebx, [ebx]
loc_5dba50:
mov eax, dword ptr [esi + _ZN9CPlantMgr19PC_PlantTextureTab0E]
cmp eax, ebx
je short loc_5dba69
push eax
call near ptr _Z16RwTextureDestroyP9RwTexture
add esp, 4
mov dword ptr [esi + _ZN9CPlantMgr19PC_PlantTextureTab0E], ebx
loc_5dba69:
mov eax, dword ptr [esi + _ZN9CPlantMgr19PC_PlantTextureTab1E]
cmp eax, ebx
je short loc_5dba82
push eax
call near ptr _Z16RwTextureDestroyP9RwTexture
add esp, 4
mov dword ptr [esi + _ZN9CPlantMgr19PC_PlantTextureTab1E], ebx
loc_5dba82:
mov eax, dword ptr [esi + _ZN9CPlantMgr19PC_PlantTextureTab2E]
cmp eax, ebx
je short loc_5dba9b
push eax
call near ptr _Z16RwTextureDestroyP9RwTexture
add esp, 4
mov dword ptr [esi + _ZN9CPlantMgr19PC_PlantTextureTab2E], ebx
loc_5dba9b:
mov eax, dword ptr [esi + _ZN9CPlantMgr19PC_PlantTextureTab3E]
cmp eax, ebx
je short loc_5dbab4
push eax
call near ptr _Z16RwTextureDestroyP9RwTexture
add esp, 4
mov dword ptr [esi + _ZN9CPlantMgr19PC_PlantTextureTab3E], ebx
loc_5dbab4:
add esi, 4
cmp esi, 010h
jl short loc_5dba50
push offset aGrass_pc
call near ptr _ZN9CTxdStore11FindTxdSlotEPKc
add esp, 4
cmp eax, -1
pop esi
pop ebx
je short loc_5dbad7
push eax
call near ptr _ZN9CTxdStore13RemoveTxdSlotEi
pop ecx
loc_5dbad7:
ret
db 090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
