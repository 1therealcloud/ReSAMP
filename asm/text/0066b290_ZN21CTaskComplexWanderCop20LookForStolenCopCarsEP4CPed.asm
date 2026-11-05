.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _Z13FindPlayerPedi:near
extern _ZN10CPlayerPed20SetWantedLevelNoDropEi:near
public _ZN21CTaskComplexWanderCop20LookForStolenCopCarsEP4CPed
public loc_66b2a8
public loc_66b2aa
public loc_66b2f3
.text segment byte public use32 'CODE'
_ZN21CTaskComplexWanderCop20LookForStolenCopCarsEP4CPed:
push -1
call near ptr _Z13FindPlayerPedi
mov eax, dword ptr [eax + 0480h]
add esp, 4
test eax, eax
je short loc_66b2a8
mov eax, dword ptr [eax]
jmp short loc_66b2aa
loc_66b2a8:
xor eax, eax
loc_66b2aa:
mov ecx, dword ptr [eax + 02Ch]
test ecx, ecx
jne short loc_66b2f3
push -1
call near ptr _Z13FindPlayerPedi
mov ecx, dword ptr [eax + 058Ch]
add esp, 4
test ecx, ecx
je short loc_66b2f3
push -1
call near ptr _Z13FindPlayerPedi
mov eax, dword ptr [eax + 058Ch]
mov cl, byte ptr [eax + 0428h]
add esp, 4
test cl, 1
je short loc_66b2f3
push 1
push -1
call near ptr _Z13FindPlayerPedi
add esp, 4
mov ecx, eax
call near ptr _ZN10CPlayerPed20SetWantedLevelNoDropEi
loc_66b2f3:
ret 4
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
