.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN11CPopulation31ConvertAllObjectsToDummyObjectsEv:near
extern _ZN12CCutsceneMgr18DeleteCutsceneDataEv:near
extern _ZN12CCutsceneMgr21ms_cutsceneLoadStatusE:byte
extern _ZN15CProjectileInfo20RemoveAllProjectilesEv:near
extern _ZN6CPools15CheckPoolsEmptyEv:near
extern _ZN6CWorld15ms_aLodPtrListsE:byte
extern _ZN6CWorld17ms_aRepeatSectorsE:byte
extern _ZN7CObject20DeleteAllTempObjectsEv:near
extern _ZN7CObject23DeleteAllMissionObjectsEv:near
extern _ZN8CPickups6ReInitEv:near
extern _ZN9CPhysical20RemoveFromMovingListEv:near
public _ZN6CWorld15ClearForRestartEv
public loc_56436e
public loc_564390
public loc_564397
public loc_5643b7
public loc_5643c3
public loc_5643c9
public loc_5643d0
public loc_5643f0
public loc_5643fc
public loc_564402
.text segment byte public use32 'CODE'
_ZN6CWorld15ClearForRestartEv:
cmp dword ptr ds:[_ZN12CCutsceneMgr21ms_cutsceneLoadStatusE], 2
jne short loc_56436e
call near ptr _ZN12CCutsceneMgr18DeleteCutsceneDataEv
loc_56436e:
push ebx
push ebp
push esi
push edi
call near ptr _ZN15CProjectileInfo20RemoveAllProjectilesEv
call near ptr _ZN7CObject20DeleteAllTempObjectsEv
call near ptr _ZN7CObject23DeleteAllMissionObjectsEv
call near ptr _ZN11CPopulation31ConvertAllObjectsToDummyObjectsEv
mov ebp, offset _ZN6CWorld17ms_aRepeatSectorsE
jmp short loc_564390
db 08Dh,049h,00h ; lea ecx, [ecx]
loc_564390:
mov edi, dword ptr [ebp + 4]
test edi, edi
je short loc_5643c9
loc_564397:
mov esi, dword ptr [edi]
mov eax, dword ptr [esi]
mov ebx, dword ptr [edi + 4]
mov ecx, esi
call dword ptr [eax + 0Ch]
mov al, byte ptr [esi + 036h]
and al, 7
cmp al, 1
jbe short loc_5643b7
cmp al, 5
jae short loc_5643b7
mov ecx, esi
call near ptr _ZN9CPhysical20RemoveFromMovingListEv
loc_5643b7:
mov ecx, dword ptr [edi]
test ecx, ecx
je short loc_5643c3
mov edx, dword ptr [ecx]
push 1
call dword ptr [edx]
loc_5643c3:
test ebx, ebx
mov edi, ebx
jne short loc_564397
loc_5643c9:
mov edi, dword ptr [ebp]
test edi, edi
je short loc_564402
loc_5643d0:
mov esi, dword ptr [edi]
mov eax, dword ptr [esi]
mov ebx, dword ptr [edi + 4]
mov ecx, esi
call dword ptr [eax + 0Ch]
mov al, byte ptr [esi + 036h]
and al, 7
cmp al, 1
jbe short loc_5643f0
cmp al, 5
jae short loc_5643f0
mov ecx, esi
call near ptr _ZN9CPhysical20RemoveFromMovingListEv
loc_5643f0:
mov ecx, dword ptr [edi]
test ecx, ecx
je short loc_5643fc
mov edx, dword ptr [ecx]
push 1
call dword ptr [edx]
loc_5643fc:
test ebx, ebx
mov edi, ebx
jne short loc_5643d0
loc_564402:
add ebp, 0Ch
cmp ebp, offset _ZN6CWorld15ms_aLodPtrListsE
jl short loc_564390
call near ptr _ZN8CPickups6ReInitEv
pop edi
pop esi
pop ebp
pop ebx
jmp near ptr _ZN6CPools15CheckPoolsEmptyEv
db 090h,090h,090h,090h,090h
.text ends
end
