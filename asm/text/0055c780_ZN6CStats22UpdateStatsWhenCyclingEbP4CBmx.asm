.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN6CStats13IncrementStatEtf:near
extern _ZN6CStats17StatReactionValueE:byte
extern _ZN6CStats19m_CycleSkillCounterE:byte
extern _ZN6CStats21m_CycleStaminaCounterE:byte
extern _ZN6CStats23UpdateFatAndMuscleStatsEj:near
extern _ZN6CStats30DisplayScriptStatUpdateMessageEhjf:near
extern _ZN6CTimer12ms_fTimeStepE:byte
extern __ftol2:near
extern _ceil:near
extern fZero:byte
extern unk_858b38:byte
extern unk_858c4c:byte
extern unk_858c54:byte
extern unk_863e54:byte
extern unk_863e58:byte
extern unk_863e5c:byte
extern unk_863e60:byte
extern unk_863e64:byte
extern unk_b78f28:byte
extern unk_b78f78:byte
extern unk_b78f7c:byte
extern unk_b78f94:byte
extern unk_b78fac:byte
public _ZN6CStats22UpdateStatsWhenCyclingEbP4CBmx
public loc_55c7af
public loc_55c7bb
public loc_55c7c1
public loc_55c7e4
public loc_55c826
public loc_55c843
public loc_55c858
public loc_55c8a1
public loc_55c8e6
public loc_55c926
public loc_55c92c
public loc_55c962
public loc_55c988
public loc_55c98a
.text segment byte public use32 'CODE'
_ZN6CStats22UpdateStatsWhenCyclingEbP4CBmx:
push ebx
mov bl, byte ptr [esp + 8]
push esi
mov esi, dword ptr [esp + 010h]
fld dword ptr [esi + 049Ch]
fabs
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 041h
je short loc_55c7af
test bl, bl
je near ptr loc_55c843
fld dword ptr ds:[unk_b78f7c]
jmp short loc_55c7c1
loc_55c7af:
test bl, bl
je short loc_55c7bb
fld dword ptr ds:[unk_b78f7c]
jmp short loc_55c7c1
loc_55c7bb:
fld dword ptr ds:[unk_b78f78]
loc_55c7c1:
call near ptr __ftol2
push eax
call near ptr _ZN6CStats23UpdateFatAndMuscleStatsEj
fild dword ptr ds:[_ZN6CStats21m_CycleStaminaCounterE]
mov eax, dword ptr ds:[_ZN6CStats21m_CycleStaminaCounterE]
add esp, 4
test eax, eax
jge short loc_55c7e4
fadd dword ptr ds:[unk_858c54]
loc_55c7e4:
fld dword ptr ds:[unk_b78f94]
fmul dword ptr ds:[unk_858c4c]
fcompp
fnstsw ax
test ah, 5
jp short loc_55c826
mov ecx, dword ptr ds:[_ZN6CStats17StatReactionValueE]
push ecx
push 016h
mov dword ptr ds:[_ZN6CStats21m_CycleStaminaCounterE], 0
call near ptr _ZN6CStats13IncrementStatEtf
mov edx, dword ptr ds:[_ZN6CStats17StatReactionValueE]
push edx
push 016h
push 1
call near ptr _ZN6CStats30DisplayScriptStatUpdateMessageEhjf
add esp, 014h
jmp short loc_55c843
loc_55c826:
fld dword ptr ds:[_ZN6CTimer12ms_fTimeStepE]
fmul dword ptr ds:[unk_858b38]
fmul dword ptr ds:[unk_858c4c]
call near ptr __ftol2
add dword ptr ds:[_ZN6CStats21m_CycleStaminaCounterE], eax
loc_55c843:
mov eax, dword ptr ds:[_ZN6CStats19m_CycleSkillCounterE]
fild dword ptr ds:[_ZN6CStats19m_CycleSkillCounterE]
test eax, eax
jge short loc_55c858
fadd dword ptr ds:[unk_858c54]
loc_55c858:
fld dword ptr ds:[unk_b78fac]
fmul dword ptr ds:[unk_858c4c]
fcompp
fnstsw ax
test ah, 5
jp short loc_55c8a1
mov ecx, dword ptr ds:[unk_b78f28]
push ecx
push 0E6h
mov dword ptr ds:[_ZN6CStats19m_CycleSkillCounterE], 0
call near ptr _ZN6CStats13IncrementStatEtf
mov edx, dword ptr ds:[unk_b78f28]
push edx
push 0E6h
push 1
call near ptr _ZN6CStats30DisplayScriptStatUpdateMessageEhjf
add esp, 014h
pop esi
pop ebx
ret
loc_55c8a1:
cmp byte ptr [esi + 0804h], 2
jae short loc_55c8e6
fld dword ptr [esi + 04Ch]
fld dword ptr [esi + 048h]
fld dword ptr [esi + 044h]
fld st(0)
fmul st(0), st(1)
fld st(2)
fmul st(0), st(3)
faddp st(1), st(0)
fld st(3)
fmul st(0), st(4)
faddp st(1), st(0)
fld dword ptr ds:[unk_863e58]
fmul dword ptr ds:[unk_863e58]
fcompp
fstp st(0)
fnstsw ax
fstp st(0)
test ah, 5
fstp st(0)
jp short loc_55c8e6
fld dword ptr ds:[unk_863e64]
jmp short loc_55c92c
loc_55c8e6:
fld dword ptr [esi + 04Ch]
fld dword ptr [esi + 048h]
fld dword ptr [esi + 044h]
fld st(0)
fmul st(0), st(1)
fld st(2)
fmul st(0), st(3)
faddp st(1), st(0)
fld st(3)
fmul st(0), st(4)
faddp st(1), st(0)
fld dword ptr ds:[unk_863e54]
fmul dword ptr ds:[unk_863e54]
fcompp
fstp st(0)
fnstsw ax
fstp st(0)
test ah, 5
fstp st(0)
jp short loc_55c98a
test bl, bl
je short loc_55c926
fld dword ptr ds:[unk_863e60]
jmp short loc_55c92c
loc_55c926:
fld dword ptr ds:[unk_863e5c]
loc_55c92c:
fcom dword ptr ds:[fZero]
fnstsw ax
test ah, 041h
jne short loc_55c988
fld dword ptr ds:[_ZN6CTimer12ms_fTimeStepE]
fmul dword ptr ds:[unk_858b38]
fmul dword ptr ds:[unk_858c4c]
call near ptr __ftol2
test eax, eax
mov dword ptr [esp + 010h], eax
fild dword ptr [esp + 010h]
jge short loc_55c962
fadd dword ptr ds:[unk_858c54]
loc_55c962:
fmulp st(1), st(0)
sub esp, 8
fstp qword ptr [esp]
call near ptr _ceil
add esp, 8
call near ptr __ftol2
mov ecx, dword ptr ds:[_ZN6CStats19m_CycleSkillCounterE]
add ecx, eax
pop esi
mov dword ptr ds:[_ZN6CStats19m_CycleSkillCounterE], ecx
pop ebx
ret
loc_55c988:
fstp st(0)
loc_55c98a:
pop esi
pop ebx
ret
db 090h,090h,090h
.text ends
end
