.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN10CGameLogic15TimeOfLastEventE:byte
extern _ZN10CGameLogic9GameStateE:byte
extern _ZN6CTimer22m_snTimeInMillisecondsE:byte
extern _ZN7CDarkel18ResetOnPlayerDeathEv:near
public _ZN11CPlayerInfo27PlayerFailedCriticalMissionEv
public loc_56e856
.text segment byte public use32 'CODE'
_ZN11CPlayerInfo27PlayerFailedCriticalMissionEv:
mov al, byte ptr [ecx + 0DCh]
test al, al
jne short loc_56e856
mov al, 3
mov byte ptr [ecx + 0DCh], al
mov byte ptr ds:[_ZN10CGameLogic9GameStateE], al
mov eax, dword ptr ds:[_ZN6CTimer22m_snTimeInMillisecondsE]
mov dword ptr ds:[_ZN10CGameLogic15TimeOfLastEventE], eax
jmp near ptr _ZN7CDarkel18ResetOnPlayerDeathEv
loc_56e856:
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
