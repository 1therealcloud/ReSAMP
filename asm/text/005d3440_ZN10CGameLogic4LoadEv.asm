.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN10CGameLogic15TimeOfLastEventE:byte
extern _ZN10CGameLogic21AfterDeathStartPointsE:byte
extern _ZN10CGameLogic23bPenaltyForDeathAppliesE:byte
extern _ZN10CGameLogic24NumAfterDeathStartPointsE:byte
extern _ZN10CGameLogic24bPenaltyForArrestAppliesE:byte
extern _ZN10CGameLogic32AfterDeathStartPointOrientationsE:byte
extern _ZN10CGameLogic9GameStateE:byte
extern _ZN19CGenericGameStorage23_LoadDataFromWorkBufferEPvi:near
public _ZN10CGameLogic4LoadEv
public loc_5d3497
public loc_5d34bc
.text segment byte public use32 'CODE'
_ZN10CGameLogic4LoadEv:
push esi
push 4
push offset _ZN10CGameLogic24NumAfterDeathStartPointsE
call near ptr _ZN19CGenericGameStorage23_LoadDataFromWorkBufferEPvi
push 1
push offset _ZN10CGameLogic23bPenaltyForDeathAppliesE
call near ptr _ZN19CGenericGameStorage23_LoadDataFromWorkBufferEPvi
push 1
push offset _ZN10CGameLogic24bPenaltyForArrestAppliesE
call near ptr _ZN19CGenericGameStorage23_LoadDataFromWorkBufferEPvi
push 1
push offset _ZN10CGameLogic9GameStateE
call near ptr _ZN19CGenericGameStorage23_LoadDataFromWorkBufferEPvi
push 4
push offset _ZN10CGameLogic15TimeOfLastEventE
call near ptr _ZN19CGenericGameStorage23_LoadDataFromWorkBufferEPvi
mov eax, dword ptr ds:[_ZN10CGameLogic24NumAfterDeathStartPointsE]
add esp, 028h
xor esi, esi
test eax, eax
jle short loc_5d34bc
push ebx
push edi
mov ebx, offset _ZN10CGameLogic32AfterDeathStartPointOrientationsE
mov edi, offset _ZN10CGameLogic21AfterDeathStartPointsE
loc_5d3497:
push 0Ch
push edi
call near ptr _ZN19CGenericGameStorage23_LoadDataFromWorkBufferEPvi
push 4
push ebx
call near ptr _ZN19CGenericGameStorage23_LoadDataFromWorkBufferEPvi
mov eax, dword ptr ds:[_ZN10CGameLogic24NumAfterDeathStartPointsE]
add esp, 010h
inc esi
add edi, 0Ch
add ebx, 4
cmp esi, eax
jl short loc_5d3497
pop edi
pop ebx
loc_5d34bc:
mov al, 1
pop esi
ret
.text ends
end
