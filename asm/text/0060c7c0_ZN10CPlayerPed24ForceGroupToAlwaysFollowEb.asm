.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN10CPlayerPed31TellGroupToStartFollowingPlayerEbbb:near
public _ZN10CPlayerPed24ForceGroupToAlwaysFollowEb
public loc_60c7e8
.text segment byte public use32 'CODE'
_ZN10CPlayerPed24ForceGroupToAlwaysFollowEb:
mov al, byte ptr [esp + 4]
test al, al
je short loc_60c7e8
mov eax, dword ptr [ecx + 0480h]
mov edx, dword ptr [eax + 034h]
push 1
push 0
or edx, 0200h
push 1
mov dword ptr [eax + 034h], edx
call near ptr _ZN10CPlayerPed31TellGroupToStartFollowingPlayerEbbb
ret 4
loc_60c7e8:
mov ecx, dword ptr [ecx + 0480h]
and dword ptr [ecx + 034h], 0FFFFFDFFh
ret 4
db 090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
