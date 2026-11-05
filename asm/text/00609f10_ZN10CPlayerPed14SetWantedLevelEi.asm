.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN7CWanted14SetWantedLevelEi:near
public _ZN10CPlayerPed14SetWantedLevelEi
public loc_609f23
.text segment byte public use32 'CODE'
_ZN10CPlayerPed14SetWantedLevelEi:
mov eax, dword ptr [ecx + 0480h]
test eax, eax
je short loc_609f23
mov eax, dword ptr [eax]
mov ecx, eax
jmp near ptr _ZN7CWanted14SetWantedLevelEi
loc_609f23:
xor eax, eax
mov ecx, eax
jmp near ptr _ZN7CWanted14SetWantedLevelEi
db 090h,090h,090h,090h
.text ends
end
