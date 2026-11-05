.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern AudioEngine:byte
extern _Z13FindPlayerPedi:near
extern _ZN10CGameLogic15TimeOfLastEventE:byte
extern _ZN10CGameLogic9GameStateE:byte
extern _ZN10CPlayerPed14SetWantedLevelEi:near
extern _ZN11CPopulation23m_AllRandomPedsThisTypeE:byte
extern _ZN12CAudioEngine24ReportFrontendAudioEventEiff:near
extern _ZN6CStats13IncrementStatEtf:near
extern _ZN6CTimer22m_snTimeInMillisecondsE:byte
extern _ZN7CDarkel11KillsNeededE:byte
extern _ZN7CDarkel12PreviousTimeE:byte
extern _ZN7CDarkel17TimeOfFrenzyStartE:byte
extern _ZN7CDarkel17bProperKillFrenzyE:byte
extern _ZN7CDarkel33DealWithWeaponChangeAtEndOfFrenzyEv:near
extern _ZN7CDarkel6StatusE:byte
extern _ZN7CDarkel9TimeLimitE:byte
extern unk_b7cf28:byte
public _ZN7CDarkel6UpdateEv
public loc_43dadb
public loc_43dafd
public loc_43db10
public loc_43db52
public loc_43db58
public loc_43db59
public loc_43db78
public loc_43dbac
public loc_43dbcc
public loc_43dbd2
public loc_43dbde
public loc_43dc0c
public loc_43dc0d
.text segment byte public use32 'CODE'
_ZN7CDarkel6UpdateEv:
push ebx
mov bx, word ptr ds:[_ZN7CDarkel6StatusE]
movzx eax, bx
dec eax
mov edx, 3
je short loc_43dadb
sub eax, edx
jne near ptr loc_43dc0d
loc_43dadb:
mov ecx, dword ptr ds:[_ZN7CDarkel17TimeOfFrenzyStartE]
mov eax, dword ptr ds:[_ZN7CDarkel9TimeLimitE]
push esi
mov esi, dword ptr ds:[_ZN6CTimer22m_snTimeInMillisecondsE]
sub ecx, esi
add ecx, eax
test ecx, ecx
jg short loc_43dafd
test eax, eax
jge near ptr loc_43dbcc
loc_43dafd:
cmp bx, 4
jne short loc_43db10
mov eax, dword ptr ds:[unk_b7cf28]
test eax, eax
je near ptr loc_43dbd2
loc_43db10:
mov eax, 010624DD3h
imul ecx
sar edx, 6
mov eax, edx
shr eax, 01Fh
add edx, eax
mov eax, dword ptr ds:[_ZN7CDarkel12PreviousTimeE]
push edi
mov edi, edx
cmp edi, eax
je short loc_43db58
cmp eax, 0Ch
jge short loc_43db52
push 03F800000h
push 0
push 021h
mov ecx, offset AudioEngine
call near ptr _ZN12CAudioEngine24ReportFrontendAudioEventEiff
mov bx, word ptr ds:[_ZN7CDarkel6StatusE]
mov esi, dword ptr ds:[_ZN6CTimer22m_snTimeInMillisecondsE]
loc_43db52:
mov dword ptr ds:[_ZN7CDarkel12PreviousTimeE], edi
loc_43db58:
pop edi
loc_43db59:
mov eax, dword ptr ds:[_ZN7CDarkel11KillsNeededE]
test eax, eax
jg near ptr loc_43dc0c
cmp bx, 4
jne short loc_43db78
mov byte ptr ds:[_ZN10CGameLogic9GameStateE], bl
mov dword ptr ds:[_ZN10CGameLogic15TimeOfLastEventE], esi
loc_43db78:
mov al, byte ptr ds:[_ZN7CDarkel17bProperKillFrenzyE]
test al, al
mov word ptr ds:[_ZN7CDarkel6StatusE], 2
mov dword ptr ds:[_ZN11CPopulation23m_AllRandomPedsThisTypeE], 0FFFFFFFFh
je short loc_43dbac
push 03F800000h
push 0A8h
call near ptr _ZN6CStats13IncrementStatEtf
mov esi, dword ptr ds:[_ZN6CTimer22m_snTimeInMillisecondsE]
add esp, 8
loc_43dbac:
push 0
push -1
mov dword ptr ds:[_ZN7CDarkel17TimeOfFrenzyStartE], esi
call near ptr _Z13FindPlayerPedi
add esp, 4
mov ecx, eax
call near ptr _ZN10CPlayerPed14SetWantedLevelEi
pop esi
pop ebx
jmp near ptr _ZN7CDarkel33DealWithWeaponChangeAtEndOfFrenzyEv
loc_43dbcc:
cmp bx, 4
jne short loc_43dbde
loc_43dbd2:
mov byte ptr ds:[_ZN10CGameLogic9GameStateE], dl
mov dword ptr ds:[_ZN10CGameLogic15TimeOfLastEventE], esi
loc_43dbde:
mov word ptr ds:[_ZN7CDarkel6StatusE], dx
mov dword ptr ds:[_ZN11CPopulation23m_AllRandomPedsThisTypeE], 0FFFFFFFFh
mov dword ptr ds:[_ZN7CDarkel17TimeOfFrenzyStartE], esi
call near ptr _ZN7CDarkel33DealWithWeaponChangeAtEndOfFrenzyEv
mov bx, word ptr ds:[_ZN7CDarkel6StatusE]
mov esi, dword ptr ds:[_ZN6CTimer22m_snTimeInMillisecondsE]
jmp near ptr loc_43db59
loc_43dc0c:
pop esi
loc_43dc0d:
pop ebx
ret
db 090h
.text ends
end
