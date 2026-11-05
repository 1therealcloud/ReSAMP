.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern CTimer__m_snTimeInMillisecondsNonClipped:byte
extern _ZN10CSpecialFX15bSnapShotActiveE:byte
extern _ZN6CTimer11m_CodePauseE:byte
extern _ZN6CTimer11m_UserPauseE:byte
extern _ZN6CTimer12ms_fTimeStepE:byte
extern _ZN6CTimer15ms_fOldTimeStepE:byte
extern _ZN6CTimer22m_snTimeInMillisecondsE:byte
extern _ZN6CTimer22ms_fTimeStepNonClippedE:byte
extern __ftol2:near
extern g_blendDistInv_:byte
extern timerDef:byte
extern unk_858b3c:byte
extern unk_858c14:byte
extern unk_858c54:byte
extern unk_858c58:byte
public _ZN6CTimer15UpdateVariablesEf
public loc_5618e6
public loc_561900
public loc_56192b
public loc_561971
public loc_561998
public loc_56199e
public loc_5619bb
.text segment byte public use32 'CODE'
_ZN6CTimer15UpdateVariablesEf:
push ecx
mov eax, dword ptr ds:[timerDef]
fild dword ptr ds:[timerDef]
test eax, eax
jge short loc_5618e6
fadd dword ptr ds:[unk_858c54]
loc_5618e6:
fdivr dword ptr [esp + 8]
mov ecx, dword ptr ds:[CTimer__m_snTimeInMillisecondsNonClipped]
test ecx, ecx
fild dword ptr ds:[CTimer__m_snTimeInMillisecondsNonClipped]
jge short loc_561900
fadd dword ptr ds:[unk_858c54]
loc_561900:
fadd st(0), st(1)
call near ptr __ftol2
fld dword ptr ds:[g_blendDistInv_]
fmul st(0), st(1)
mov dword ptr ds:[CTimer__m_snTimeInMillisecondsNonClipped], eax
fstp dword ptr ds:[_ZN6CTimer22ms_fTimeStepNonClippedE]
call near ptr __ftol2
cmp eax, 012Ch
jbe short loc_56192b
mov eax, 012Ch
loc_56192b:
fld dword ptr ds:[_ZN6CTimer22ms_fTimeStepNonClippedE]
mov ecx, dword ptr ds:[_ZN6CTimer22m_snTimeInMillisecondsE]
fcomp dword ptr ds:[unk_858c58]
add ecx, eax
mov dword ptr ds:[_ZN6CTimer22m_snTimeInMillisecondsE], ecx
fnstsw ax
test ah, 5
jp short loc_561971
mov al, byte ptr ds:[_ZN6CTimer11m_UserPauseE]
test al, al
jne short loc_561971
mov al, byte ptr ds:[_ZN6CTimer11m_CodePauseE]
test al, al
jne short loc_561971
mov al, byte ptr ds:[_ZN10CSpecialFX15bSnapShotActiveE]
test al, al
jne short loc_561971
mov dword ptr ds:[_ZN6CTimer22ms_fTimeStepNonClippedE], 03C23D70Ah
loc_561971:
fld dword ptr ds:[_ZN6CTimer22ms_fTimeStepNonClippedE]
mov edx, dword ptr ds:[_ZN6CTimer12ms_fTimeStepE]
fcomp dword ptr ds:[unk_858b3c]
mov dword ptr ds:[_ZN6CTimer15ms_fOldTimeStepE], edx
fnstsw ax
test ah, 5
jp short loc_561998
fld dword ptr ds:[_ZN6CTimer22ms_fTimeStepNonClippedE]
jmp short loc_56199e
loc_561998:
fld dword ptr ds:[unk_858b3c]
loc_56199e:
fst dword ptr [esp + 8]
fcomp dword ptr ds:[unk_858c14]
fnstsw ax
test ah, 041h
jp short loc_5619bb
mov dword ptr ds:[_ZN6CTimer12ms_fTimeStepE], 03727C5ACh
pop ecx
ret
loc_5619bb:
mov eax, dword ptr [esp + 8]
mov dword ptr ds:[_ZN6CTimer12ms_fTimeStepE], eax
pop ecx
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
