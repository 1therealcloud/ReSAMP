.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN25CTaskComplexKillPedOnFoot18CreateFirstSubTaskEP4CPed:near
extern _ZN27CTaskComplexDestroyCarArmed32CalculateSearchPositionAndRangesEP4CPed:near
extern fOne:byte
public _ZN32CTaskComplexKillPedOnFootStealth17CreateNextSubTaskEP4CPed
public loc_62b7b5
public loc_62b7cb
public loc_62b7fa
.text segment byte public use32 'CODE'
_ZN32CTaskComplexKillPedOnFootStealth17CreateNextSubTaskEP4CPed:
push esi
mov esi, ecx
mov ecx, dword ptr [esi + 8]
test ecx, ecx
je short loc_62b7cb
mov eax, dword ptr [ecx]
call dword ptr [eax + 010h]
cmp eax, 0F4h
je short loc_62b7b5
mov ecx, dword ptr [esi + 8]
mov edx, dword ptr [ecx]
call dword ptr [edx + 010h]
cmp eax, 03A7h
jne short loc_62b7cb
loc_62b7b5:
cmp dword ptr [esi + 044h], -1
jne short loc_62b7cb
mov eax, dword ptr [esp + 8]
push eax
mov ecx, esi
call near ptr _ZN25CTaskComplexKillPedOnFoot18CreateFirstSubTaskEP4CPed
pop esi
ret 4
loc_62b7cb:
mov eax, dword ptr [esi + 010h]
test eax, eax
je short loc_62b7fa
fld dword ptr [eax + 0540h]
fcomp dword ptr ds:[fOne]
fnstsw ax
test ah, 5
jnp short loc_62b7fa
mov ecx, dword ptr [esp + 8]
push ecx
mov ecx, esi
push 0516h
call near ptr _ZN27CTaskComplexDestroyCarArmed32CalculateSearchPositionAndRangesEP4CPed
pop esi
ret 4
loc_62b7fa:
mov edx, dword ptr [esp + 8]
push edx
mov ecx, esi
push 0516h
call near ptr _ZN27CTaskComplexDestroyCarArmed32CalculateSearchPositionAndRangesEP4CPed
pop esi
ret 4
db 090h
.text ends
end
