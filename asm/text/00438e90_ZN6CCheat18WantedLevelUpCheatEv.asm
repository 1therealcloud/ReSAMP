.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _Z13FindPlayerPedi:near
extern _ZN10CPlayerPed16CheatWantedLevelEi:near
public _ZN6CCheat18WantedLevelUpCheatEv
public loc_438ea8
public loc_438eaa
public loc_438ee4
public loc_438eff
.text segment byte public use32 'CODE'
_ZN6CCheat18WantedLevelUpCheatEv:
push -1
call near ptr _Z13FindPlayerPedi
mov eax, dword ptr [eax + 0480h]
add esp, 4
test eax, eax
je short loc_438ea8
mov eax, dword ptr [eax]
jmp short loc_438eaa
loc_438ea8:
xor eax, eax
loc_438eaa:
mov eax, dword ptr [eax + 02Ch]
add eax, 2
cmp eax, 6
jge short loc_438eff
push -1
call near ptr _Z13FindPlayerPedi
mov eax, dword ptr [eax + 0480h]
add esp, 4
test eax, eax
je short loc_438ee4
mov eax, dword ptr [eax]
mov eax, dword ptr [eax + 02Ch]
add eax, 2
push eax
push -1
call near ptr _Z13FindPlayerPedi
add esp, 4
mov ecx, eax
call near ptr _ZN10CPlayerPed16CheatWantedLevelEi
ret
loc_438ee4:
xor eax, eax
mov eax, dword ptr [eax + 02Ch]
add eax, 2
push eax
push -1
call near ptr _Z13FindPlayerPedi
add esp, 4
mov ecx, eax
call near ptr _ZN10CPlayerPed16CheatWantedLevelEi
ret
loc_438eff:
mov eax, 6
push eax
push -1
call near ptr _Z13FindPlayerPedi
add esp, 4
mov ecx, eax
call near ptr _ZN10CPlayerPed16CheatWantedLevelEi
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
