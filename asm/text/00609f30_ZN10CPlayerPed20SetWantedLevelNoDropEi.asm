.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN7CWanted20SetWantedLevelNoDropEi:near
public _ZN10CPlayerPed20SetWantedLevelNoDropEi
public loc_609f43
.text segment byte public use32 'CODE'
_ZN10CPlayerPed20SetWantedLevelNoDropEi:
mov eax, dword ptr [ecx + 0480h]
test eax, eax
je short loc_609f43
mov eax, dword ptr [eax]
mov ecx, eax
jmp near ptr _ZN7CWanted20SetWantedLevelNoDropEi
loc_609f43:
xor eax, eax
mov ecx, eax
jmp near ptr _ZN7CWanted20SetWantedLevelNoDropEi
db 090h,090h,090h,090h
.text ends
end
