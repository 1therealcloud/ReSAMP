.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _Z13FindPlayerPedi:near
extern _ZN10CGameLogic9SkipStateE:byte
extern _ZN10CPlayerPed25KeepAreaAroundPlayerClearEv:near
extern _ZN17CVehicleRecording9bUseCarAIE:byte
extern _ZN4CPad12GetHandBrakeEv:near
extern _ZN4CPad13GetAccelerateEv:near
extern _ZN4CPad14GetExitVehicleEv:near
extern _ZN4CPad17GetSteeringUpDownEv:near
extern _ZN4CPad20GetSteeringLeftRightEv:near
extern _ZN4CPad6GetPadEi:near
extern _ZN4CPad8GetBrakeEv:near
extern _ZN6CTimer12ms_fTimeStepE:byte
extern _ZN6CTimer22m_snTimeInMillisecondsE:byte
extern _ZN7CCamera20m_bUseMouse3rdPersonE:byte
extern _ZN8CVehicle22m_bEnableMouseSteeringE:byte
extern __CIpow:near
extern fMinusOne:byte
extern fOne:byte
extern fTrainPlaneLODDistance:byte
extern fZero:byte
extern unk_858b10:byte
extern unk_858b88:byte
extern unk_858c58:byte
extern unk_858cc4:byte
extern unk_859018:byte
extern unk_8595ec:byte
extern unk_859a3c:byte
extern unk_871254:byte
extern unk_871300:byte
extern unk_871304:byte
extern unk_871308:byte
extern unk_87130c:byte
extern unk_b73424:byte
extern unk_b73428:byte
extern unk_c1c804:byte
extern unk_c1cc04:byte
public _ZN5CBike20ProcessControlInputsEh
public loc_6be35d
public loc_6be38a
public loc_6be434
public loc_6be46a
public loc_6be4e8
public loc_6be53d
public loc_6be562
public loc_6be57f
public loc_6be5a8
public loc_6be5c4
public loc_6be633
public loc_6be64f
public loc_6be655
public loc_6be691
public loc_6be6d3
public loc_6be72a
public loc_6be7f5
public loc_6be800
public loc_6be80b
public loc_6be817
public loc_6be83f
public loc_6be84f
public loc_6be864
public loc_6be86a
public loc_6be86c
public loc_6be872
public loc_6be891
public loc_6be8ae
public loc_6be8cc
public loc_6be8f1
public loc_6be90b
public loc_6be932
public loc_6be938
public loc_6be93e
public loc_6be9f8
public loc_6be9fa
.text segment byte public use32 'CODE'
_ZN5CBike20ProcessControlInputsEh:
sub esp, 014h
push ebx
push ebp
push esi
mov esi, ecx
mov eax, dword ptr [esi + 014h]
fld dword ptr [esi + 04Ch]
fmul dword ptr [eax + 018h]
lea ebp, [esi + 044h]
fld dword ptr [ebp + 4]
add eax, 010h
fmul dword ptr [eax + 4]
push edi
movzx edi, byte ptr [esp + 028h]
push edi
faddp st(1), st(0)
fld dword ptr [ebp]
fmul dword ptr [eax]
faddp st(1), st(0)
fstp dword ptr [esp + 014h]
call near ptr _ZN4CPad6GetPadEi
add esp, 4
mov ecx, eax
call near ptr _ZN4CPad14GetExitVehicleEv
test al, al
je short loc_6be35d
or byte ptr [esi + 0428h], 020h
jmp short loc_6be38a
loc_6be35d:
push edi
call near ptr _ZN4CPad6GetPadEi
add esp, 4
mov ecx, eax
call near ptr _ZN4CPad12GetHandBrakeEv
mov bl, byte ptr [esi + 0428h]
test ax, ax
setne al
shl al, 5
xor al, bl
and al, 020h
mov cl, bl
xor cl, al
mov byte ptr [esi + 0428h], cl
loc_6be38a:
mov al, byte ptr ds:[_ZN7CCamera20m_bUseMouse3rdPersonE]
test al, al
mov ebx, 2
je near ptr loc_6be5c4
mov al, byte ptr ds:[_ZN8CVehicle22m_bEnableMouseSteeringE]
test al, al
je near ptr loc_6be5c4
push edi
call near ptr _ZN4CPad6GetPadEi
fld dword ptr ds:[unk_b73424]
fcomp dword ptr ds:[fZero]
add esp, 4
fnstsw ax
test ah, 044h
jp near ptr loc_6be4e8
push edi
call near ptr _ZN4CPad6GetPadEi
fld dword ptr ds:[unk_b73428]
fcomp dword ptr ds:[fZero]
add esp, 4
fnstsw ax
test ah, 044h
jp near ptr loc_6be4e8
fld dword ptr [esi + 058Ch]
fabs
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 041h
jne short loc_6be434
cmp dword ptr ds:[unk_c1cc04], ebx
jne short loc_6be434
push edi
call near ptr _ZN4CPad6GetPadEi
add esp, 4
mov ecx, eax
call near ptr _ZN4CPad20GetSteeringLeftRightEv
test ax, ax
jne short loc_6be434
push edi
call near ptr _ZN4CPad6GetPadEi
add esp, 4
mov ecx, eax
call near ptr _ZN4CPad17GetSteeringUpDownEv
test ax, ax
je near ptr loc_6be4e8
loc_6be434:
push edi
call near ptr _ZN4CPad6GetPadEi
add esp, 4
mov ecx, eax
call near ptr _ZN4CPad20GetSteeringLeftRightEv
test ax, ax
jne short loc_6be46a
push edi
call near ptr _ZN4CPad6GetPadEi
add esp, 4
mov ecx, eax
call near ptr _ZN4CPad17GetSteeringUpDownEv
test ax, ax
jne short loc_6be46a
cmp dword ptr ds:[unk_c1cc04], ebx
je near ptr loc_6be655
loc_6be46a:
mov eax, dword ptr ds:[_ZN6CTimer12ms_fTimeStepE]
push edi
mov dword ptr ds:[unk_c1cc04], 0
mov dword ptr [esp + 018h], eax
call near ptr _ZN4CPad6GetPadEi
add esp, 4
mov ecx, eax
call near ptr _ZN4CPad20GetSteeringLeftRightEv
movsx ecx, ax
neg ecx
mov dword ptr [esp + 028h], ecx
push edi
fild dword ptr [esp + 02Ch]
fmul dword ptr ds:[unk_858b88]
fsub dword ptr [esi + 058Ch]
fmul dword ptr [esp + 018h]
fmul dword ptr ds:[unk_871300]
fadd dword ptr [esi + 058Ch]
fstp dword ptr [esi + 058Ch]
mov edx, dword ptr ds:[_ZN6CTimer12ms_fTimeStepE]
mov dword ptr [esp + 018h], edx
call near ptr _ZN4CPad6GetPadEi
add esp, 4
mov ecx, eax
call near ptr _ZN4CPad17GetSteeringUpDownEv
movsx eax, ax
neg eax
mov dword ptr [esp + 028h], eax
fild dword ptr [esp + 028h]
jmp near ptr loc_6be633
loc_6be4e8:
push edi
mov dword ptr ds:[unk_c1cc04], ebx
call near ptr _ZN4CPad6GetPadEi
add esp, 4
cmp word ptr [eax + 02Ch], 0
jne short loc_6be53d
push edi
call near ptr _ZN4CPad6GetPadEi
fld dword ptr ds:[unk_b73424]
fmul dword ptr ds:[unk_871304]
push edi
fadd dword ptr [esi + 058Ch]
fstp dword ptr [esi + 058Ch]
call near ptr _ZN4CPad6GetPadEi
fld dword ptr ds:[unk_b73428]
add esp, 8
fmul dword ptr ds:[unk_871304]
fadd dword ptr [esi + 0650h]
fstp dword ptr [esi + 0650h]
loc_6be53d:
fld dword ptr [esi + 058Ch]
fabs
fcomp dword ptr ds:[unk_871308]
fnstsw ax
test ah, 5
jnp short loc_6be562
push edi
call near ptr _ZN4CPad6GetPadEi
add esp, 4
cmp word ptr [eax + 02Ch], 0
je short loc_6be57f
loc_6be562:
fld dword ptr ds:[unk_87130c]
fld dword ptr ds:[_ZN6CTimer12ms_fTimeStepE]
call near ptr __CIpow
fmul dword ptr [esi + 058Ch]
fstp dword ptr [esi + 058Ch]
loc_6be57f:
fld dword ptr [esi + 0650h]
fabs
fcomp dword ptr ds:[unk_871308]
fnstsw ax
test ah, 5
jnp short loc_6be5a8
push edi
call near ptr _ZN4CPad6GetPadEi
add esp, 4
cmp word ptr [eax + 02Ch], 0
je near ptr loc_6be655
loc_6be5a8:
fld dword ptr ds:[unk_87130c]
fld dword ptr ds:[_ZN6CTimer12ms_fTimeStepE]
call near ptr __CIpow
fmul dword ptr [esi + 0650h]
jmp near ptr loc_6be64f
loc_6be5c4:
mov ecx, dword ptr ds:[_ZN6CTimer12ms_fTimeStepE]
push edi
mov dword ptr [esp + 018h], ecx
call near ptr _ZN4CPad6GetPadEi
add esp, 4
mov ecx, eax
call near ptr _ZN4CPad20GetSteeringLeftRightEv
movsx edx, ax
neg edx
mov dword ptr [esp + 028h], edx
push edi
fild dword ptr [esp + 02Ch]
fmul dword ptr ds:[unk_858b88]
fsub dword ptr [esi + 058Ch]
fmul dword ptr [esp + 018h]
fmul dword ptr ds:[unk_871300]
fadd dword ptr [esi + 058Ch]
fstp dword ptr [esi + 058Ch]
mov eax, dword ptr ds:[_ZN6CTimer12ms_fTimeStepE]
mov dword ptr [esp + 018h], eax
call near ptr _ZN4CPad6GetPadEi
add esp, 4
mov ecx, eax
call near ptr _ZN4CPad17GetSteeringUpDownEv
movsx ecx, ax
neg ecx
mov dword ptr [esp + 028h], ecx
fild dword ptr [esp + 028h]
loc_6be633:
fmul dword ptr ds:[unk_858b88]
fsub dword ptr [esi + 0650h]
fmul dword ptr [esp + 014h]
fmul dword ptr ds:[unk_858cc4]
fadd dword ptr [esi + 0650h]
loc_6be64f:
fstp dword ptr [esi + 0650h]
loc_6be655:
mov edx, dword ptr [esi + 058Ch]
mov dword ptr [esp + 028h], edx
fld dword ptr [esp + 028h]
fcomp dword ptr ds:[fMinusOne]
fnstsw ax
test ah, 041h
jne near ptr loc_6be7f5
fld dword ptr [esp + 028h]
fld dword ptr [esp + 028h]
fcomp dword ptr ds:[fOne]
fnstsw ax
test ah, 5
jnp short loc_6be691
fstp st(0)
fld dword ptr ds:[fOne]
loc_6be691:
mov eax, dword ptr [esi + 0650h]
fstp dword ptr [esi + 058Ch]
mov dword ptr [esp + 028h], eax
fld dword ptr [esp + 028h]
fcomp dword ptr ds:[fMinusOne]
fnstsw ax
test ah, 041h
jne near ptr loc_6be800
fld dword ptr [esp + 028h]
fld dword ptr [esp + 028h]
fcomp dword ptr ds:[fOne]
fnstsw ax
test ah, 5
jnp short loc_6be6d3
fstp st(0)
fld dword ptr ds:[fOne]
loc_6be6d3:
push edi
fstp dword ptr [esi + 0650h]
call near ptr _ZN4CPad6GetPadEi
add esp, 4
mov ecx, eax
call near ptr _ZN4CPad13GetAccelerateEv
push edi
movsx ebx, ax
call near ptr _ZN4CPad6GetPadEi
add esp, 4
mov ecx, eax
call near ptr _ZN4CPad8GetBrakeEv
movsx ecx, ax
sub ebx, ecx
mov dword ptr [esp + 028h], ebx
fild dword ptr [esp + 028h]
fmul dword ptr ds:[unk_859a3c]
fst dword ptr [esp + 014h]
fld dword ptr [esp + 010h]
fcomp dword ptr ds:[fZero]
fld dword ptr [esp + 010h]
fnstsw ax
test ah, 5
jp short loc_6be72a
fchs
loc_6be72a:
fcomp dword ptr ds:[unk_858c58]
fnstsw ax
test ah, 5
jp near ptr loc_6be817
push edi
fstp st(0)
call near ptr _ZN4CPad6GetPadEi
add esp, 4
mov ecx, eax
call near ptr _ZN4CPad13GetAccelerateEv
movsx edx, ax
mov dword ptr [esp + 028h], edx
fild dword ptr [esp + 028h]
fcomp dword ptr ds:[fTrainPlaneLODDistance]
fnstsw ax
test ah, 041h
jne near ptr loc_6be80b
push edi
call near ptr _ZN4CPad6GetPadEi
add esp, 4
mov ecx, eax
call near ptr _ZN4CPad8GetBrakeEv
movsx eax, ax
mov dword ptr [esp + 028h], eax
fild dword ptr [esp + 028h]
fcomp dword ptr ds:[fTrainPlaneLODDistance]
fnstsw ax
test ah, 041h
jne short loc_6be80b
cmp dword ptr [esi + 0594h], 0Ah
je short loc_6be80b
push edi
call near ptr _ZN4CPad6GetPadEi
add esp, 4
mov ecx, eax
call near ptr _ZN4CPad13GetAccelerateEv
movsx ecx, ax
mov dword ptr [esp + 028h], ecx
push edi
fild dword ptr [esp + 02Ch]
fmul dword ptr ds:[unk_859a3c]
fstp dword ptr [esi + 049Ch]
call near ptr _ZN4CPad6GetPadEi
add esp, 4
mov ecx, eax
call near ptr _ZN4CPad8GetBrakeEv
movsx edx, ax
mov dword ptr [esp + 028h], edx
mov word ptr [esi + 07A8h], 1
xor ebx, ebx
fild dword ptr [esp + 028h]
fmul dword ptr ds:[unk_859a3c]
fstp dword ptr [esi + 04A0h]
jmp short loc_6be872
loc_6be7f5:
fld dword ptr ds:[fMinusOne]
jmp near ptr loc_6be691
loc_6be800:
fld dword ptr ds:[fMinusOne]
jmp near ptr loc_6be6d3
loc_6be80b:
mov eax, dword ptr [esp + 014h]
mov dword ptr [esi + 049Ch], eax
jmp short loc_6be86a
loc_6be817:
fld dword ptr [esp + 010h]
fcomp dword ptr ds:[fZero]
fnstsw ax
fcom dword ptr ds:[fZero]
test ah, 1
fnstsw ax
jne short loc_6be84f
xor ebx, ebx
test ah, 1
jne short loc_6be83f
fstp dword ptr [esi + 049Ch]
jmp short loc_6be86c
loc_6be83f:
fchs
mov dword ptr [esi + 049Ch], ebx
fstp dword ptr [esi + 04A0h]
jmp short loc_6be872
loc_6be84f:
test ah, 1
jne short loc_6be864
xor ebx, ebx
fstp dword ptr [esi + 04A0h]
mov dword ptr [esi + 049Ch], ebx
jmp short loc_6be872
loc_6be864:
fstp dword ptr [esi + 049Ch]
loc_6be86a:
xor ebx, ebx
loc_6be86c:
mov dword ptr [esi + 04A0h], ebx
loc_6be872:
fld dword ptr [esi + 058Ch]
fcomp dword ptr ds:[fZero]
fld dword ptr [esi + 058Ch]
fld st(0)
fmul st(0), st(1)
fnstsw ax
test ah, 1
je short loc_6be891
fchs
loc_6be891:
mov al, byte ptr [esi + 0424h]
fstp dword ptr ds:[unk_c1c804]
db 03Ah,0C3h ; cmp al, bl
fstp st(0)
jl short loc_6be8ae
movsx ecx, al
cmp byte ptr [ecx + _ZN17CVehicleRecording9bUseCarAIE], bl
je short loc_6be8cc
loc_6be8ae:
mov edx, dword ptr [esi + 0384h]
fld dword ptr [edx + 0A0h]
fmul dword ptr ds:[unk_8595ec]
fmul dword ptr ds:[unk_c1c804]
fstp dword ptr [esi + 0494h]
loc_6be8cc:
test byte ptr [esi + 0429h], 010h
mov edi, 03F800000h
je short loc_6be93e
mov eax, dword ptr ds:[_ZN6CTimer22m_snTimeInMillisecondsE]
and eax, 03C00h
cmp eax, 03000h
jae short loc_6be8f1
mov dword ptr [esi + 049Ch], edi
loc_6be8f1:
mov ecx, dword ptr ds:[_ZN6CTimer22m_snTimeInMillisecondsE]
shr ecx, 0Ah
add ecx, 6
and ecx, 0Fh
cmp cl, 0Ch
jae short loc_6be90b
mov dword ptr [esi + 04A0h], ebx
loc_6be90b:
mov cl, byte ptr [esi + 0428h]
fld dword ptr [esi + 0494h]
and cl, 0DFh
mov byte ptr [esi + 0428h], cl
mov eax, dword ptr ds:[_ZN6CTimer22m_snTimeInMillisecondsE]
test ah, 8
je short loc_6be932
fadd dword ptr ds:[unk_859018]
jmp short loc_6be938
loc_6be932:
fsub dword ptr ds:[unk_858b10]
loc_6be938:
fstp dword ptr [esi + 0494h]
loc_6be93e:
push ebx
call near ptr _ZN4CPad6GetPadEi
add esp, 4
cmp word ptr [eax + 010Eh], bx
je near ptr loc_6be9fa
cmp dword ptr ds:[_ZN10CGameLogic9SkipStateE], 2
je near ptr loc_6be9fa
mov al, byte ptr [esi + 0428h]
or al, 020h
push -1
mov dword ptr [esi + 04A0h], edi
mov byte ptr [esi + 0428h], al
mov dword ptr [esi + 049Ch], ebx
call near ptr _Z13FindPlayerPedi
add esp, 4
mov ecx, eax
call near ptr _ZN10CPlayerPed25KeepAreaAroundPlayerClearEv
fld dword ptr [ebp + 8]
fld dword ptr [ebp + 4]
fld dword ptr [ebp]
fld st(0)
fmul st(0), st(1)
fld st(2)
fmul st(0), st(3)
faddp st(1), st(0)
fld st(3)
fmul st(0), st(4)
faddp st(1), st(0)
fsqrt
fstp st(3)
fstp st(0)
fstp st(0)
fcom dword ptr ds:[unk_871254]
fnstsw ax
test ah, 041h
jne short loc_6be9f8
fdivr dword ptr ds:[unk_871254]
pop edi
pop esi
fld st(0)
fmul dword ptr [ebp]
fstp dword ptr [esp + 010h]
mov edx, dword ptr [esp + 010h]
fld st(0)
fmul dword ptr [ebp + 4]
fstp dword ptr [esp + 014h]
mov eax, dword ptr [esp + 014h]
fmul dword ptr [ebp + 8]
mov dword ptr [ebp], edx
mov dword ptr [ebp + 4], eax
fstp dword ptr [esp + 018h]
mov ecx, dword ptr [esp + 018h]
mov dword ptr [ebp + 8], ecx
pop ebp
pop ebx
add esp, 014h
ret 4
loc_6be9f8:
fstp st(0)
loc_6be9fa:
pop edi
pop esi
pop ebp
pop ebx
add esp, 014h
ret 4
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
