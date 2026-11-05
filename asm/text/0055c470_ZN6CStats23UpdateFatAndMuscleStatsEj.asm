.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN6CStats12m_FatCounterE:byte
extern _ZN6CStats13IncrementStatEtf:near
extern _ZN6CStats18m_MaxHealthCounterE:byte
extern _ZN6CStats20CheckForStatsMessageEb:near
extern _ZN6CStats30DisplayScriptStatUpdateMessageEhjf:near
extern _ZN6CTimer12ms_fTimeStepE:byte
extern __ftol2:near
extern fZero:byte
extern unk_858b38:byte
extern unk_858c4c:byte
extern unk_858c54:byte
extern unk_b78f34:byte
extern unk_b78f3c:byte
extern unk_b78f6c:byte
extern unk_b78f70:byte
extern unk_b78fb8:byte
extern unk_b78fc4:byte
extern unk_b793d4:byte
extern unk_b793dc:byte
extern unk_b79534:byte
public _ZN6CStats23UpdateFatAndMuscleStatsEj
public loc_55c486
public loc_55c4f4
public loc_55c4ff
public loc_55c537
public loc_55c556
public loc_55c58a
public loc_55c595
public loc_55c5b1
public loc_55c5e5
public loc_55c5fa
public loc_55c63c
.text segment byte public use32 'CODE'
_ZN6CStats23UpdateFatAndMuscleStatsEj:
push ecx
mov eax, dword ptr ds:[_ZN6CStats12m_FatCounterE]
fild dword ptr ds:[_ZN6CStats12m_FatCounterE]
test eax, eax
jge short loc_55c486
fadd dword ptr ds:[unk_858c54]
loc_55c486:
fld dword ptr ds:[unk_b78fb8]
fmul dword ptr ds:[unk_858c4c]
fcompp
fnstsw ax
test ah, 5
jp near ptr loc_55c5b1
fld dword ptr ds:[unk_b793d4]
mov dword ptr ds:[_ZN6CStats12m_FatCounterE], 0
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 041h
jne near ptr loc_55c556
fld dword ptr ds:[unk_b78f6c]
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 041h
jne short loc_55c4ff
fld dword ptr ds:[unk_b793d4]
fsub dword ptr ds:[unk_b78f6c]
fcom dword ptr ds:[fZero]
fnstsw ax
test ah, 041h
je short loc_55c4f4
fstp st(0)
fld dword ptr ds:[fZero]
loc_55c4f4:
fstp dword ptr ds:[unk_b793d4]
call near ptr _ZN6CStats20CheckForStatsMessageEb
loc_55c4ff:
mov ecx, dword ptr ds:[unk_b78f34]
push ecx
push 017h
call near ptr _ZN6CStats13IncrementStatEtf
mov al, byte ptr ds:[unk_b79534]
add esp, 8
cmp al, 1
jne short loc_55c537
mov eax, dword ptr ds:[unk_b78f34]
push eax
push 017h
push 1
mov byte ptr ds:[unk_b79534], 2
call near ptr _ZN6CStats30DisplayScriptStatUpdateMessageEhjf
add esp, 0Ch
jmp near ptr loc_55c5e5
loc_55c537:
mov edx, dword ptr ds:[unk_b78f6c]
push edx
push 015h
push 0
mov byte ptr ds:[unk_b79534], 1
call near ptr _ZN6CStats30DisplayScriptStatUpdateMessageEhjf
add esp, 0Ch
jmp near ptr loc_55c5e5
loc_55c556:
fld dword ptr ds:[unk_b78f70]
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 041h
jne short loc_55c595
fld dword ptr ds:[unk_b793dc]
fsub dword ptr ds:[unk_b78f70]
fcom dword ptr ds:[fZero]
fnstsw ax
test ah, 041h
je short loc_55c58a
fstp st(0)
fld dword ptr ds:[fZero]
loc_55c58a:
fstp dword ptr ds:[unk_b793dc]
call near ptr _ZN6CStats20CheckForStatsMessageEb
loc_55c595:
mov ecx, dword ptr ds:[unk_b78f70]
push ecx
push 017h
push 0
mov byte ptr ds:[unk_b79534], 3
call near ptr _ZN6CStats30DisplayScriptStatUpdateMessageEhjf
add esp, 0Ch
jmp short loc_55c5e5
loc_55c5b1:
fld dword ptr ds:[_ZN6CTimer12ms_fTimeStepE]
fmul dword ptr ds:[unk_858b38]
fmul dword ptr ds:[unk_858c4c]
call near ptr __ftol2
mov edx, eax
imul edx, dword ptr [esp + 8]
mov eax, 0CCCCCCCDh
mul edx
mov eax, dword ptr ds:[_ZN6CStats12m_FatCounterE]
shr edx, 3
add eax, edx
mov dword ptr ds:[_ZN6CStats12m_FatCounterE], eax
loc_55c5e5:
mov eax, dword ptr ds:[_ZN6CStats18m_MaxHealthCounterE]
fild dword ptr ds:[_ZN6CStats18m_MaxHealthCounterE]
test eax, eax
jge short loc_55c5fa
fadd dword ptr ds:[unk_858c54]
loc_55c5fa:
fld dword ptr ds:[unk_b78fc4]
fmul dword ptr ds:[unk_858c4c]
fcompp
fnstsw ax
test ah, 5
jp short loc_55c63c
mov ecx, dword ptr ds:[unk_b78f3c]
push ecx
push 018h
call near ptr _ZN6CStats13IncrementStatEtf
mov edx, dword ptr ds:[unk_b78f3c]
push edx
push 018h
push 1
call near ptr _ZN6CStats30DisplayScriptStatUpdateMessageEhjf
add esp, 014h
mov dword ptr ds:[_ZN6CStats18m_MaxHealthCounterE], 0
pop ecx
ret
loc_55c63c:
fld dword ptr ds:[_ZN6CTimer12ms_fTimeStepE]
fmul dword ptr ds:[unk_858b38]
fmul dword ptr ds:[unk_858c4c]
call near ptr __ftol2
add dword ptr ds:[_ZN6CStats18m_MaxHealthCounterE], eax
pop ecx
ret
db 090h,090h,090h,090h,090h
.text ends
end
