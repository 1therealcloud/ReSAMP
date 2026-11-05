.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _LockPipelineExpandData:near
extern _Z14RxPipelineLockP10RxPipeline:near
extern _Z16RxPipelineCreatev:near
extern _Z18RxLockedPipeUnlockP10RxPipeline:near
extern _Z18_rxPipelineDestroyP10RxPipeline:near
public _RxPipelineClone
public loc_806af2
public loc_806b1f
public loc_806b28
.text segment byte public use32 'CODE'
_RxPipelineClone:
push esi
push edi
mov edi, dword ptr [esp + 0Ch]
test edi, edi
je short loc_806b28
cmp dword ptr [edi], 0
jne short loc_806b28
call near ptr _Z16RxPipelineCreatev
mov esi, eax
test esi, esi
je short loc_806b28
mov eax, dword ptr [edi + 02Ch]
mov dword ptr [esi + 02Ch], eax
mov ecx, dword ptr [edi + 030h]
mov dword ptr [esi + 030h], ecx
mov eax, dword ptr [edi + 4]
test eax, eax
jne short loc_806af2
mov eax, esi
pop edi
pop esi
ret
loc_806af2:
push esi
call near ptr _Z14RxPipelineLockP10RxPipeline
add esp, 4
test eax, eax
je short loc_806b1f
push edi
push esi
call near ptr _LockPipelineExpandData
add esp, 8
test eax, eax
je short loc_806b1f
push esi
call near ptr _Z18RxLockedPipeUnlockP10RxPipeline
add esp, 4
test eax, eax
je short loc_806b1f
mov eax, esi
pop edi
pop esi
ret
loc_806b1f:
push esi
call near ptr _Z18_rxPipelineDestroyP10RxPipeline
add esp, 4
loc_806b28:
pop edi
xor eax, eax
pop esi
ret
db 090h,090h,090h
.text ends
end
