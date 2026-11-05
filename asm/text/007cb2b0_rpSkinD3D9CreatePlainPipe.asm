.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern ?nodeD3D9SkinAtomicAllInOneCSL@?1??RxNodeDefinitionGetD3D9SkinAtomicAllInOne@@9@9:byte
extern _RwD3D9GetCaps:near
extern _Z14RxPipelineLockP10RxPipeline:near
extern _Z16RxPipelineCreatev:near
extern _Z18RxLockedPipeUnlockP10RxPipeline:near
extern _Z18_rxPipelineDestroyP10RxPipeline:near
extern _Z23RxLockedPipeAddFragmentP10RxPipelinePjP16RxNodeDefinitionz:near
extern unk_c978e0:byte
extern unk_c978e4:byte
extern unk_c978e8:byte
extern unk_c978ec:byte
public __rpSkinD3D9CreatePlainPipe
public loc_7cb314
public loc_7cb332
public loc_7cb375
public loc_7cb380
.text segment byte public use32 'CODE'
__rpSkinD3D9CreatePlainPipe:
call near ptr _RwD3D9GetCaps
mov cl, byte ptr [eax + 01Eh]
and ecx, 1
mov dword ptr ds:[unk_c978e0], ecx
je short loc_7cb314
mov edx, dword ptr [eax + 0C4h]
and edx, 0FFFFh
cmp edx, 0101h
jb short loc_7cb314
mov ecx, dword ptr [eax + 0CCh]
and ecx, 0FFFFh
cmp ecx, 0101h
jb short loc_7cb314
mov dword ptr ds:[unk_c978e4], 1
mov eax, dword ptr [eax + 0C8h]
mov dword ptr ds:[unk_c978ec], eax
lea edx, [eax - 0Ch]
mov eax, 0AAAAAAABh
mul edx
shr edx, 1
mov dword ptr ds:[unk_c978e8], edx
jmp short loc_7cb332
loc_7cb314:
mov dword ptr ds:[unk_c978e4], 0
mov dword ptr ds:[unk_c978e8], 0
mov dword ptr ds:[unk_c978ec], 0
loc_7cb332:
push esi
call near ptr _Z16RxPipelineCreatev
mov esi, eax
test esi, esi
je short loc_7cb380
push esi
mov dword ptr [esi + 02Ch], 0116h
mov dword ptr [esi + 030h], 1
call near ptr _Z14RxPipelineLockP10RxPipeline
add esp, 4
test eax, eax
je short loc_7cb375
push 0
push offset ?nodeD3D9SkinAtomicAllInOneCSL@?1??RxNodeDefinitionGetD3D9SkinAtomicAllInOne@@9@9
push 0
push eax
call near ptr _Z23RxLockedPipeAddFragmentP10RxPipelinePjP16RxNodeDefinitionz
push eax
call near ptr _Z18RxLockedPipeUnlockP10RxPipeline
add esp, 014h
mov eax, esi
pop esi
ret
loc_7cb375:
push esi
call near ptr _Z18_rxPipelineDestroyP10RxPipeline
add esp, 4
xor esi, esi
loc_7cb380:
mov eax, esi
pop esi
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
