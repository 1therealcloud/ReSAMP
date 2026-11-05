.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN7CWanted16CheatWantedLevelEi:near
public _ZN10CPlayerPed16CheatWantedLevelEi
public loc_609f63
.text segment byte public use32 'CODE'
_ZN10CPlayerPed16CheatWantedLevelEi:
mov eax, dword ptr [ecx + 0480h]
test eax, eax
je short loc_609f63
mov eax, dword ptr [eax]
mov ecx, eax
jmp near ptr _ZN7CWanted16CheatWantedLevelEi
loc_609f63:
xor eax, eax
mov ecx, eax
jmp near ptr _ZN7CWanted16CheatWantedLevelEi
db 090h,090h,090h,090h
.text ends
end
