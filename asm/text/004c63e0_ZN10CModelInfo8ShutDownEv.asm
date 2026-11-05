.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern CModelBase__clear_0:near
extern _Z14RwFrameDestroyP7RwFrame:near
extern _Z15RpAtomicDestroyP8RpAtomic:near
extern _Z16RpAtomicSetFrameP8RpAtomicP7RwFrame:near
extern _Z16RwTextureDestroyP9RwTexture:near
extern _ZN10CMemoryMgr4FreeEPv:near
extern _d2fxModels:byte
extern atomicModels:byte
extern clumpModels:byte
extern damageAtomicModels:byte
extern lodAtomicModels:byte
extern lodTimeModels:byte
extern pedModels:byte
extern timeModels:byte
extern unk_aae954:byte
extern unk_b1bf5c:byte
extern unk_b1c938:byte
extern unk_b1c964:byte
extern unk_b1e12c:byte
extern unk_b1e15c:byte
extern unk_b1e95c:byte
extern unk_b1f654:byte
extern unk_b478fc:byte
extern unk_b4c310:byte
extern vehicleModels:byte
extern weaponModels:byte
public _ZN10CModelInfo8ShutDownEv
public loc_4c63f6
public loc_4c640a
public loc_4c6420
public loc_4c6434
public loc_4c6444
public loc_4c6458
public loc_4c6468
public loc_4c647c
public loc_4c6490
public loc_4c64a4
public loc_4c64b4
public loc_4c64c8
public loc_4c64d8
public loc_4c64ec
public loc_4c6500
public loc_4c6517
public loc_4c6527
public loc_4c653b
public loc_4c6550
public loc_4c656a
public loc_4c657d
public loc_4c6594
public loc_4c65b3
public loc_4c65c5
public loc_4c65d6
.text segment byte public use32 'CODE'
_ZN10CModelInfo8ShutDownEv:
mov eax, dword ptr ds:[atomicModels]
push ebx
push ebp
push esi
xor ebp, ebp
xor esi, esi
cmp eax, ebp
push edi
jle short loc_4c640a
mov edi, offset unk_aae954
loc_4c63f6:
mov ecx, edi
call near ptr CModelBase__clear_0
mov eax, dword ptr ds:[atomicModels]
inc esi
add edi, 020h
cmp esi, eax
jl short loc_4c63f6
loc_4c640a:
mov eax, dword ptr ds:[damageAtomicModels]
xor esi, esi
cmp eax, ebp
jle short loc_4c6434
mov edi, offset unk_b1bf5c
db 08Dh,09Bh,00h,00h,00h,00h ; lea ebx, [ebx]
loc_4c6420:
mov ecx, edi
call near ptr CModelBase__clear_0
mov eax, dword ptr ds:[damageAtomicModels]
inc esi
add edi, 024h
cmp esi, eax
jl short loc_4c6420
loc_4c6434:
mov eax, dword ptr ds:[lodAtomicModels]
xor esi, esi
cmp eax, ebp
jle short loc_4c6458
mov edi, offset unk_b1c938
loc_4c6444:
mov ecx, edi
call near ptr CModelBase__clear_0
mov eax, dword ptr ds:[lodAtomicModels]
inc esi
add edi, 024h
cmp esi, eax
jl short loc_4c6444
loc_4c6458:
mov eax, dword ptr ds:[timeModels]
xor esi, esi
cmp eax, ebp
jle short loc_4c647c
mov edi, offset unk_b1c964
loc_4c6468:
mov ecx, edi
call near ptr CModelBase__clear_0
mov eax, dword ptr ds:[timeModels]
inc esi
add edi, 024h
cmp esi, eax
jl short loc_4c6468
loc_4c647c:
mov eax, dword ptr ds:[lodTimeModels]
xor esi, esi
cmp eax, ebp
jle short loc_4c64a4
mov edi, offset unk_b1e12c
db 08Dh,064h,024h,00h ; lea esp, [esp]
loc_4c6490:
mov ecx, edi
call near ptr CModelBase__clear_0
mov eax, dword ptr ds:[lodTimeModels]
inc esi
add edi, 028h
cmp esi, eax
jl short loc_4c6490
loc_4c64a4:
mov eax, dword ptr ds:[weaponModels]
xor esi, esi
cmp eax, ebp
jle short loc_4c64c8
mov edi, offset unk_b1e15c
loc_4c64b4:
mov ecx, edi
call near ptr CModelBase__clear_0
mov eax, dword ptr ds:[weaponModels]
inc esi
add edi, 028h
cmp esi, eax
jl short loc_4c64b4
loc_4c64c8:
mov eax, dword ptr ds:[clumpModels]
xor esi, esi
cmp eax, ebp
jle short loc_4c64ec
mov edi, offset unk_b1e95c
loc_4c64d8:
mov ecx, edi
call near ptr CModelBase__clear_0
mov eax, dword ptr ds:[clumpModels]
inc esi
add edi, 024h
cmp esi, eax
jl short loc_4c64d8
loc_4c64ec:
mov eax, dword ptr ds:[vehicleModels]
xor esi, esi
cmp eax, ebp
jle short loc_4c6517
mov edi, offset unk_b1f654
db 08Dh,064h,024h,00h ; lea esp, [esp]
loc_4c6500:
mov ecx, edi
call near ptr CModelBase__clear_0
mov eax, dword ptr ds:[vehicleModels]
inc esi
add edi, 0308h
cmp esi, eax
jl short loc_4c6500
loc_4c6517:
mov eax, dword ptr ds:[pedModels]
xor esi, esi
cmp eax, ebp
jle short loc_4c653b
mov edi, offset unk_b478fc
loc_4c6527:
mov ecx, edi
call near ptr CModelBase__clear_0
mov eax, dword ptr ds:[pedModels]
inc esi
add edi, 044h
cmp esi, eax
jl short loc_4c6527
loc_4c653b:
mov eax, dword ptr ds:[_d2fxModels]
xor ebx, ebx
cmp eax, ebp
jle near ptr loc_4c65d6
mov esi, offset unk_b4c310
nop
loc_4c6550:
mov al, byte ptr [esi - 028h]
test al, al
jne short loc_4c657d
mov eax, dword ptr [esi - 4]
cmp eax, ebp
je short loc_4c656a
push eax
call near ptr _Z16RwTextureDestroyP9RwTexture
add esp, 4
mov dword ptr [esi - 4], ebp
loc_4c656a:
mov eax, dword ptr [esi]
cmp eax, ebp
je short loc_4c65c5
push eax
call near ptr _Z16RwTextureDestroyP9RwTexture
add esp, 4
mov dword ptr [esi], ebp
jmp short loc_4c65c5
loc_4c657d:
cmp al, 7
jne short loc_4c65c5
mov eax, dword ptr [esi - 0Ch]
cmp eax, ebp
je short loc_4c6594
push eax
call near ptr _ZN10CMemoryMgr4FreeEPv
add esp, 4
mov dword ptr [esi - 0Ch], ebp
loc_4c6594:
mov edi, dword ptr [esi - 8]
cmp edi, ebp
je short loc_4c65c5
mov ebp, dword ptr [edi + 4]
test ebp, ebp
je short loc_4c65b3
push 0
push edi
call near ptr _Z16RpAtomicSetFrameP8RpAtomicP7RwFrame
push ebp
call near ptr _Z14RwFrameDestroyP7RwFrame
add esp, 0Ch
loc_4c65b3:
push edi
call near ptr _Z15RpAtomicDestroyP8RpAtomic
add esp, 4
mov dword ptr [esi - 8], 0
xor ebp, ebp
loc_4c65c5:
mov eax, dword ptr ds:[_d2fxModels]
inc ebx
add esi, 040h
cmp ebx, eax
jl near ptr loc_4c6550
loc_4c65d6:
pop edi
pop esi
mov dword ptr ds:[atomicModels], ebp
mov dword ptr ds:[damageAtomicModels], ebp
mov dword ptr ds:[lodAtomicModels], ebp
mov dword ptr ds:[timeModels], ebp
mov dword ptr ds:[lodTimeModels], ebp
mov dword ptr ds:[weaponModels], ebp
mov dword ptr ds:[clumpModels], ebp
mov dword ptr ds:[vehicleModels], ebp
mov dword ptr ds:[pedModels], ebp
mov dword ptr ds:[_d2fxModels], ebp
pop ebp
pop ebx
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
