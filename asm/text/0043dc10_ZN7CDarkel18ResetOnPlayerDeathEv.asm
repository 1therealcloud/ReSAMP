.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN11CPopulation23m_AllRandomPedsThisTypeE:byte
extern _ZN4CHud14SetHelpMessageEPcbbb:near
extern _ZN6CTimer22m_snTimeInMillisecondsE:byte
extern _ZN7CDarkel17TimeOfFrenzyStartE:byte
extern _ZN7CDarkel33DealWithWeaponChangeAtEndOfFrenzyEv:near
extern _ZN7CDarkel6StatusE:byte
public _ZN7CDarkel18ResetOnPlayerDeathEv
public loc_43dc32
public loc_43dc54
.text segment byte public use32 'CODE'
_ZN7CDarkel18ResetOnPlayerDeathEv:
push 0
push 0
push 1
push 0
call near ptr _ZN4CHud14SetHelpMessageEPcbbb
mov ax, word ptr ds:[_ZN7CDarkel6StatusE]
add esp, 010h
db 066h,03Dh,01h,00h ; cmp ax, 1
je short loc_43dc32
db 066h,03Dh,04h,00h ; cmp ax, 4
jne short loc_43dc54
loc_43dc32:
mov eax, dword ptr ds:[_ZN6CTimer22m_snTimeInMillisecondsE]
mov word ptr ds:[_ZN7CDarkel6StatusE], 3
mov dword ptr ds:[_ZN11CPopulation23m_AllRandomPedsThisTypeE], 0FFFFFFFFh
mov dword ptr ds:[_ZN7CDarkel17TimeOfFrenzyStartE], eax
jmp near ptr _ZN7CDarkel33DealWithWeaponChangeAtEndOfFrenzyEv
loc_43dc54:
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
