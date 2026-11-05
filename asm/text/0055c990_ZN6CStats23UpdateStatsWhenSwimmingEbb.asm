.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN6CStats13IncrementStatEtf:near
extern _ZN6CStats20m_SwimStaminaCounterE:byte
extern _ZN6CStats23UpdateFatAndMuscleStatsEj:near
extern _ZN6CStats23m_SwimUnderWaterCounterE:byte
extern _ZN6CStats30DisplayScriptStatUpdateMessageEhjf:near
extern _ZN6CTimer12ms_fTimeStepE:byte
extern __ftol2:near
extern unk_858b38:byte
extern unk_858c4c:byte
extern unk_858c54:byte
extern unk_b78f14:byte
extern unk_b78f38:byte
extern unk_b78f80:byte
extern unk_b78f84:byte
extern unk_b78f98:byte
extern unk_b78fc0:byte
public _ZN6CStats23UpdateStatsWhenSwimmingEbb
public loc_55c9a9
public loc_55c9af
public loc_55c9d2
public loc_55ca14
public loc_55ca31
public loc_55ca4e
public loc_55ca96
public loc_55cab3
.text segment byte public use32 'CODE'
_ZN6CStats23UpdateStatsWhenSwimmingEbb:
push ecx
mov al, byte ptr [esp + 8]
test al, al
jne short loc_55c9a9
mov al, byte ptr [esp + 0Ch]
test al, al
jne short loc_55c9a9
fld dword ptr ds:[unk_b78f80]
jmp short loc_55c9af
loc_55c9a9:
fld dword ptr ds:[unk_b78f84]
loc_55c9af:
call near ptr __ftol2
push eax
call near ptr _ZN6CStats23UpdateFatAndMuscleStatsEj
fild dword ptr ds:[_ZN6CStats20m_SwimStaminaCounterE]
mov eax, dword ptr ds:[_ZN6CStats20m_SwimStaminaCounterE]
add esp, 4
test eax, eax
jge short loc_55c9d2
fadd dword ptr ds:[unk_858c54]
loc_55c9d2:
fld dword ptr ds:[unk_b78f98]
fmul dword ptr ds:[unk_858c4c]
fcompp
fnstsw ax
test ah, 5
jp short loc_55ca14
mov ecx, dword ptr ds:[unk_b78f14]
push ecx
push 016h
mov dword ptr ds:[_ZN6CStats20m_SwimStaminaCounterE], 0
call near ptr _ZN6CStats13IncrementStatEtf
mov edx, dword ptr ds:[unk_b78f14]
push edx
push 016h
push 1
call near ptr _ZN6CStats30DisplayScriptStatUpdateMessageEhjf
add esp, 014h
jmp short loc_55ca31
loc_55ca14:
fld dword ptr ds:[_ZN6CTimer12ms_fTimeStepE]
fmul dword ptr ds:[unk_858b38]
fmul dword ptr ds:[unk_858c4c]
call near ptr __ftol2
add dword ptr ds:[_ZN6CStats20m_SwimStaminaCounterE], eax
loc_55ca31:
mov al, byte ptr [esp + 8]
test al, al
je short loc_55cab3
mov eax, dword ptr ds:[_ZN6CStats23m_SwimUnderWaterCounterE]
fild dword ptr ds:[_ZN6CStats23m_SwimUnderWaterCounterE]
test eax, eax
jge short loc_55ca4e
fadd dword ptr ds:[unk_858c54]
loc_55ca4e:
fld dword ptr ds:[unk_b78fc0]
fmul dword ptr ds:[unk_858c4c]
fcompp
fnstsw ax
test ah, 5
jp short loc_55ca96
mov ecx, dword ptr ds:[unk_b78f38]
push ecx
push 0E1h
mov dword ptr ds:[_ZN6CStats23m_SwimUnderWaterCounterE], 0
call near ptr _ZN6CStats13IncrementStatEtf
mov edx, dword ptr ds:[unk_b78f38]
push edx
push 0E1h
push 1
call near ptr _ZN6CStats30DisplayScriptStatUpdateMessageEhjf
add esp, 014h
pop ecx
ret
loc_55ca96:
fld dword ptr ds:[_ZN6CTimer12ms_fTimeStepE]
fmul dword ptr ds:[unk_858b38]
fmul dword ptr ds:[unk_858c4c]
call near ptr __ftol2
add dword ptr ds:[_ZN6CStats23m_SwimUnderWaterCounterE], eax
loc_55cab3:
pop ecx
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
