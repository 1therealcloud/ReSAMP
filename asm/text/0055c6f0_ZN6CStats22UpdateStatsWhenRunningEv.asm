.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN6CStats13IncrementStatEtf:near
extern _ZN6CStats16m_RunningCounterE:byte
extern _ZN6CStats23UpdateFatAndMuscleStatsEj:near
extern _ZN6CStats30DisplayScriptStatUpdateMessageEhjf:near
extern _ZN6CTimer12ms_fTimeStepE:byte
extern __ftol2:near
extern unk_858b38:byte
extern unk_858c4c:byte
extern unk_858c54:byte
extern unk_b78f1c:byte
extern unk_b78f8c:byte
extern unk_b78fa0:byte
public _ZN6CStats22UpdateStatsWhenRunningEv
public loc_55c71a
public loc_55c75c
.text segment byte public use32 'CODE'
_ZN6CStats22UpdateStatsWhenRunningEv:
push ecx
fld dword ptr ds:[unk_b78f8c]
call near ptr __ftol2
push eax
call near ptr _ZN6CStats23UpdateFatAndMuscleStatsEj
fild dword ptr ds:[_ZN6CStats16m_RunningCounterE]
mov eax, dword ptr ds:[_ZN6CStats16m_RunningCounterE]
add esp, 4
test eax, eax
jge short loc_55c71a
fadd dword ptr ds:[unk_858c54]
loc_55c71a:
fld dword ptr ds:[unk_b78fa0]
fmul dword ptr ds:[unk_858c4c]
fcompp
fnstsw ax
test ah, 5
jp short loc_55c75c
mov ecx, dword ptr ds:[unk_b78f1c]
push ecx
push 016h
mov dword ptr ds:[_ZN6CStats16m_RunningCounterE], 0
call near ptr _ZN6CStats13IncrementStatEtf
mov edx, dword ptr ds:[unk_b78f1c]
push edx
push 016h
push 1
call near ptr _ZN6CStats30DisplayScriptStatUpdateMessageEhjf
add esp, 014h
pop ecx
ret
loc_55c75c:
fld dword ptr ds:[_ZN6CTimer12ms_fTimeStepE]
fmul dword ptr ds:[unk_858b38]
fmul dword ptr ds:[unk_858c4c]
call near ptr __ftol2
add dword ptr ds:[_ZN6CStats16m_RunningCounterE], eax
pop ecx
ret
db 090h,090h,090h,090h,090h
.text ends
end
