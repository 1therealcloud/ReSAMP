.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN10CGameLogic17LaRiotsActiveHereEv:near
extern _ZN12CCutsceneMgr10ms_runningE:byte
extern _ZN17CTheCarGenerators34GenerateEvenIfPlayerIsCloseCounterE:byte
extern _ZN5CGame8currAreaE:byte
extern _ZN6CPlane27DoPlaneGenerationAndRemovalEv:near
extern _ZN6CTimer12ms_fTimeStepE:byte
extern _ZN6CTimer22m_snTimeInMillisecondsE:byte
extern _ZN6CTimer30m_snPreviousTimeInMillisecondsE:byte
extern _ZN6CTrain27DoTrainGenerationAndRemovalEv:near
extern _ZN8CCarCtrl13NumRandomCarsE:byte
extern _ZN8CCarCtrl20GenerateOneRandomCarEv:near
extern _ZN8CCarCtrl22CountDownToCarsAtStartE:byte
extern _ZN8CCarCtrl28GenerateEmergencyServicesCarEv:near
extern _ZN8CCarCtrl29TimeNextMadDriverChaseCreatedE:byte
extern _ZN9CGangWars19DontCreateCiviliansEv:near
extern randomf:near
extern unk_858b38:byte
extern unk_85902c:byte
public _ZN8CCarCtrl18GenerateRandomCarsEv
public loc_4341d0
public loc_4341d1
public loc_434217
public loc_434251
public loc_434263
public loc_43426d
.text segment byte public use32 'CODE'
_ZN8CCarCtrl18GenerateRandomCarsEv:
mov al, byte ptr ds:[_ZN12CCutsceneMgr10ms_runningE]
test al, al
je short loc_4341d1
mov byte ptr ds:[_ZN8CCarCtrl22CountDownToCarsAtStartE], 2
loc_4341d0:
ret
loc_4341d1:
call near ptr _ZN9CGangWars19DontCreateCiviliansEv
test al, al
jne short loc_4341d0
mov eax, dword ptr ds:[_ZN5CGame8currAreaE]
test eax, eax
jne short loc_4341d0
call near ptr _ZN10CGameLogic17LaRiotsActiveHereEv
test al, al
je short loc_434217
fld dword ptr ds:[_ZN8CCarCtrl29TimeNextMadDriverChaseCreatedE]
fcomp dword ptr ds:[unk_85902c]
fnstsw ax
test ah, 041h
jne short loc_434217
push 043F00000h
push 043700000h
call near ptr randomf
add esp, 8
fstp dword ptr ds:[_ZN8CCarCtrl29TimeNextMadDriverChaseCreatedE]
loc_434217:
fld dword ptr ds:[_ZN6CTimer12ms_fTimeStepE]
mov eax, dword ptr ds:[_ZN8CCarCtrl13NumRandomCarsE]
cmp eax, 02Dh
fmul dword ptr ds:[unk_858b38]
fsubr dword ptr ds:[_ZN8CCarCtrl29TimeNextMadDriverChaseCreatedE]
fstp dword ptr ds:[_ZN8CCarCtrl29TimeNextMadDriverChaseCreatedE]
jge short loc_43426d
mov al, byte ptr ds:[_ZN8CCarCtrl22CountDownToCarsAtStartE]
test al, al
je short loc_434263
dec al
mov byte ptr ds:[_ZN8CCarCtrl22CountDownToCarsAtStartE], al
jne short loc_43426d
push esi
mov esi, 064h
loc_434251:
call near ptr _ZN8CCarCtrl20GenerateOneRandomCarEv
dec esi
jne short loc_434251
mov byte ptr ds:[_ZN17CTheCarGenerators34GenerateEvenIfPlayerIsCloseCounterE], 014h
pop esi
jmp short loc_43426d
loc_434263:
call near ptr _ZN8CCarCtrl20GenerateOneRandomCarEv
call near ptr _ZN8CCarCtrl20GenerateOneRandomCarEv
loc_43426d:
call near ptr _ZN6CTrain27DoTrainGenerationAndRemovalEv
call near ptr _ZN6CPlane27DoPlaneGenerationAndRemovalEv
mov eax, dword ptr ds:[_ZN6CTimer30m_snPreviousTimeInMillisecondsE]
xor eax, dword ptr ds:[_ZN6CTimer22m_snTimeInMillisecondsE]
test eax, 0FFFFF000h
je near ptr loc_4341d0
jmp near ptr _ZN8CCarCtrl28GenerateEmergencyServicesCarEv
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
