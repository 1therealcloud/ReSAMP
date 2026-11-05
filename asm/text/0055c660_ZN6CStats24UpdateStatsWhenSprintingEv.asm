.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN6CStats13IncrementStatEtf:near
extern _ZN6CStats22m_SprintStaminaCounterE:byte
extern _ZN6CStats23UpdateFatAndMuscleStatsEj:near
extern _ZN6CStats30DisplayScriptStatUpdateMessageEhjf:near
extern _ZN6CTimer12ms_fTimeStepE:byte
extern __ftol2:near
extern unk_858b38:byte
extern unk_858c4c:byte
extern unk_858c54:byte
extern unk_b78f18:byte
extern unk_b78f88:byte
extern unk_b78f9c:byte
public _ZN6CStats24UpdateStatsWhenSprintingEv
public loc_55c68a
public loc_55c6cc
.text segment byte public use32 'CODE'
_ZN6CStats24UpdateStatsWhenSprintingEv:
push ecx
fld dword ptr ds:[unk_b78f88]
call near ptr __ftol2
push eax
call near ptr _ZN6CStats23UpdateFatAndMuscleStatsEj
fild dword ptr ds:[_ZN6CStats22m_SprintStaminaCounterE]
mov eax, dword ptr ds:[_ZN6CStats22m_SprintStaminaCounterE]
add esp, 4
test eax, eax
jge short loc_55c68a
fadd dword ptr ds:[unk_858c54]
loc_55c68a:
fld dword ptr ds:[unk_b78f9c]
fmul dword ptr ds:[unk_858c4c]
fcompp
fnstsw ax
test ah, 5
jp short loc_55c6cc
mov ecx, dword ptr ds:[unk_b78f18]
push ecx
push 016h
mov dword ptr ds:[_ZN6CStats22m_SprintStaminaCounterE], 0
call near ptr _ZN6CStats13IncrementStatEtf
mov edx, dword ptr ds:[unk_b78f18]
push edx
push 016h
push 1
call near ptr _ZN6CStats30DisplayScriptStatUpdateMessageEhjf
add esp, 014h
pop ecx
ret
loc_55c6cc:
fld dword ptr ds:[_ZN6CTimer12ms_fTimeStepE]
fmul dword ptr ds:[unk_858b38]
fmul dword ptr ds:[unk_858c4c]
call near ptr __ftol2
add dword ptr ds:[_ZN6CStats22m_SprintStaminaCounterE], eax
pop ecx
ret
db 090h,090h,090h,090h,090h
.text ends
end
