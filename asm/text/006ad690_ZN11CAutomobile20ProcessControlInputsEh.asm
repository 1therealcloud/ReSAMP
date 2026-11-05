.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _Z13FindPlayerPedi:near
extern _ZN10CGameLogic34IsPlayerAllowedToGoInThisDirectionEP10CPlayerPed7CVectorf:near
extern _ZN10CGameLogic9SkipStateE:byte
extern _ZN10CPlayerPed25KeepAreaAroundPlayerClearEv:near
extern _ZN4CPad12GetHandBrakeEv:near
extern _ZN4CPad13GetAccelerateEv:near
extern _ZN4CPad14GetExitVehicleEv:near
extern _ZN4CPad20GetSteeringLeftRightEv:near
extern _ZN4CPad6GetPadEi:near
extern _ZN4CPad8GetBrakeEv:near
extern _ZN6CTimer12ms_fTimeStepE:byte
extern _ZN7CCamera20m_bUseMouse3rdPersonE:byte
extern _ZN8CVehicle22m_bEnableMouseSteeringE:byte
extern _ZNK12CTaskManager20FindActiveTaskByTypeEi:near
extern _ZNK12CTaskManager21GetSimplestActiveTaskEv:near
extern __CIpow:near
extern _rand:near
extern fMinusOne:byte
extern fOne:byte
extern fTrainPlaneLODDistance:byte
extern fZero:byte
extern g_blendDistInv_:byte
extern unk_858b88:byte
extern unk_858b8c:byte
extern unk_858c24:byte
extern unk_858c58:byte
extern unk_8595ec:byte
extern unk_859a3c:byte
extern unk_86c330:byte
extern unk_871058:byte
extern unk_87105c:byte
extern unk_871060:byte
extern unk_871064:byte
extern unk_871254:byte
extern unk_8d3204:byte
extern unk_8d3208:byte
extern unk_b6f1a8:byte
extern unk_b73424:byte
extern unk_c1c218:byte
extern unk_c1cc04:byte
public _ZN11CAutomobile20ProcessControlInputsEh
public loc_6ad763
public loc_6ad771
public loc_6ad79f
public loc_6ad80f
public loc_6ad831
public loc_6ad873
public loc_6ad8a3
public loc_6ad8d1
public loc_6ad8f0
public loc_6ad92f
public loc_6ad941
public loc_6ad964
public loc_6ad981
public loc_6ada46
public loc_6ada6c
public loc_6ada87
public loc_6adaa4
public loc_6adabb
public loc_6adb7c
public loc_6adb8b
public loc_6adbc1
public loc_6adbf6
public loc_6adc08
public loc_6adc12
public loc_6adc18
public loc_6adc64
public loc_6adcdb
public loc_6adcfa
public loc_6add59
public loc_6add65
public loc_6add6b
public loc_6adda4
public loc_6addb0
public loc_6addbc
public loc_6addc3
public loc_6addde
public loc_6addf5
public loc_6ade89
public loc_6ade9b
public loc_6adeb1
public loc_6adeb3
public loc_6adeda
.text segment byte public use32 'CODE'
_ZN11CAutomobile20ProcessControlInputsEh:
sub esp, 018h
push ebx
mov bl, byte ptr [esp + 020h]
push ebp
push esi
mov esi, ecx
mov eax, dword ptr [esi + 014h]
fld dword ptr [esi + 04Ch]
fmul dword ptr [eax + 018h]
add eax, 010h
fld dword ptr [esi + 048h]
xor ebp, ebp
fmul dword ptr [eax + 4]
push edi
mov byte ptr [esp + 013h], 0
faddp st(1), st(0)
fld dword ptr [esi + 044h]
fmul dword ptr [eax]
mov eax, dword ptr [esi + 0460h]
cmp eax, ebp
faddp st(1), st(0)
fstp dword ptr [esp + 014h]
je near ptr loc_6ad771
mov eax, dword ptr [eax + 047Ch]
push 032Eh
lea ecx, [eax + 4]
call near ptr _ZNK12CTaskManager20FindActiveTaskByTypeEi
test eax, eax
jne near ptr loc_6ad771
mov eax, dword ptr [esi + 0460h]
cmp dword ptr [eax + 0530h], 03Fh
je short loc_6ad763
mov eax, dword ptr [eax + 047Ch]
push 0337h
lea ecx, [eax + 4]
call near ptr _ZNK12CTaskManager20FindActiveTaskByTypeEi
test eax, eax
jne short loc_6ad763
mov eax, dword ptr [esi + 0460h]
mov eax, dword ptr [eax + 047Ch]
push 0339h
lea ecx, [eax + 4]
call near ptr _ZNK12CTaskManager20FindActiveTaskByTypeEi
test eax, eax
jne short loc_6ad763
mov ecx, dword ptr [esi + 0460h]
mov eax, dword ptr [ecx + 047Ch]
push 0329h
lea ecx, [eax + 4]
call near ptr _ZNK12CTaskManager20FindActiveTaskByTypeEi
test eax, eax
jne short loc_6ad763
movzx edx, bl
push edx
call near ptr _ZN4CPad6GetPadEi
add esp, 4
mov ecx, eax
call near ptr _ZN4CPad14GetExitVehicleEv
test al, al
je short loc_6ad771
loc_6ad763:
or byte ptr [esi + 0428h], 020h
mov byte ptr [esp + 013h], 1
jmp short loc_6ad79f
loc_6ad771:
movzx eax, bl
push eax
call near ptr _ZN4CPad6GetPadEi
add esp, 4
mov ecx, eax
call near ptr _ZN4CPad12GetHandBrakeEv
mov cl, byte ptr [esi + 0428h]
test ax, ax
setne al
shl al, 5
xor al, cl
and al, 020h
xor cl, al
mov byte ptr [esi + 0428h], cl
loc_6ad79f:
mov al, byte ptr ds:[_ZN7CCamera20m_bUseMouse3rdPersonE]
test al, al
je near ptr loc_6ad8f0
mov al, byte ptr ds:[_ZN8CVehicle22m_bEnableMouseSteeringE]
test al, al
je near ptr loc_6ad8f0
movzx edi, bl
push edi
call near ptr _ZN4CPad6GetPadEi
add esp, 4
fld dword ptr ds:[unk_b73424]
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 044h
jp near ptr loc_6ad873
fld dword ptr [esi + 058Ch]
fabs
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 041h
jne short loc_6ad80f
cmp dword ptr ds:[unk_c1cc04], 2
jne short loc_6ad80f
push edi
call near ptr _ZN4CPad6GetPadEi
add esp, 4
mov ecx, eax
call near ptr _ZN4CPad20GetSteeringLeftRightEv
test ax, ax
je short loc_6ad873
loc_6ad80f:
push edi
call near ptr _ZN4CPad6GetPadEi
add esp, 4
mov ecx, eax
call near ptr _ZN4CPad20GetSteeringLeftRightEv
test ax, ax
jne short loc_6ad831
cmp dword ptr ds:[unk_c1cc04], 2
je near ptr loc_6ad941
loc_6ad831:
mov ecx, dword ptr ds:[_ZN6CTimer12ms_fTimeStepE]
push edi
mov dword ptr [esp + 01Ch], ecx
call near ptr _ZN4CPad6GetPadEi
add esp, 4
mov ecx, eax
call near ptr _ZN4CPad20GetSteeringLeftRightEv
movsx edx, ax
neg edx
mov dword ptr [esp + 02Ch], edx
fild dword ptr [esp + 02Ch]
fmul dword ptr ds:[unk_858b88]
fsub dword ptr [esi + 058Ch]
fmul dword ptr [esp + 018h]
fmul dword ptr ds:[unk_871058]
jmp near ptr loc_6ad92f
loc_6ad873:
push edi
call near ptr _ZN4CPad6GetPadEi
add esp, 4
cmp word ptr [eax + 02Ch], bp
jne short loc_6ad8a3
push edi
call near ptr _ZN4CPad6GetPadEi
fld dword ptr ds:[unk_b73424]
fmul dword ptr ds:[unk_87105c]
add esp, 4
fadd dword ptr [esi + 058Ch]
fstp dword ptr [esi + 058Ch]
loc_6ad8a3:
mov dword ptr ds:[unk_c1cc04], 2
fld dword ptr [esi + 058Ch]
fabs
fcomp dword ptr ds:[unk_871060]
fnstsw ax
test ah, 5
jnp short loc_6ad8d1
push edi
call near ptr _ZN4CPad6GetPadEi
add esp, 4
cmp word ptr [eax + 02Ch], bp
je short loc_6ad941
loc_6ad8d1:
fld dword ptr ds:[unk_871064]
fld dword ptr ds:[_ZN6CTimer12ms_fTimeStepE]
call near ptr __CIpow
fmul dword ptr [esi + 058Ch]
fstp dword ptr [esi + 058Ch]
jmp short loc_6ad941
loc_6ad8f0:
mov eax, dword ptr ds:[_ZN6CTimer12ms_fTimeStepE]
movzx edi, bl
push edi
mov dword ptr [esp + 01Ch], eax
call near ptr _ZN4CPad6GetPadEi
add esp, 4
mov ecx, eax
call near ptr _ZN4CPad20GetSteeringLeftRightEv
movsx ecx, ax
neg ecx
mov dword ptr [esp + 02Ch], ecx
fild dword ptr [esp + 02Ch]
fmul dword ptr ds:[unk_858b88]
fsub dword ptr [esi + 058Ch]
fmul dword ptr ds:[unk_871058]
fmul dword ptr [esp + 018h]
loc_6ad92f:
fadd dword ptr [esi + 058Ch]
fstp dword ptr [esi + 058Ch]
mov dword ptr ds:[unk_c1cc04], ebp
loc_6ad941:
mov edx, dword ptr [esi + 058Ch]
fld dword ptr ds:[fOne]
mov dword ptr [esp + 02Ch], edx
fcomp dword ptr [esp + 02Ch]
fnstsw ax
test ah, 5
jp short loc_6ad964
fld dword ptr ds:[fOne]
jmp short loc_6ad981
loc_6ad964:
fld dword ptr [esp + 02Ch]
fld dword ptr ds:[fMinusOne]
fcomp dword ptr [esp + 02Ch]
fnstsw ax
test ah, 041h
jne short loc_6ad981
fstp st(0)
fld dword ptr ds:[fMinusOne]
loc_6ad981:
push edi
fstp dword ptr [esi + 058Ch]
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
movsx eax, ax
sub ebx, eax
mov dword ptr [esp + 02Ch], ebx
fild dword ptr [esp + 02Ch]
fmul dword ptr ds:[unk_859a3c]
fst dword ptr [esp + 02Ch]
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 044h
jp short loc_6ada46
mov eax, dword ptr [esi + 0460h]
cmp eax, ebp
je short loc_6ada46
mov eax, dword ptr [eax + 047Ch]
lea ecx, [eax + 4]
call near ptr _ZNK12CTaskManager21GetSimplestActiveTaskEv
test eax, eax
je short loc_6ada46
mov ecx, dword ptr [esi + 0460h]
mov eax, dword ptr [ecx + 047Ch]
lea ecx, [eax + 4]
call near ptr _ZNK12CTaskManager21GetSimplestActiveTaskEv
mov edx, dword ptr [eax]
mov ecx, eax
call dword ptr [edx + 010h]
cmp eax, 03FEh
jne short loc_6ada46
cmp word ptr ds:[unk_b6f1a8], 037h
jne short loc_6ada46
push edi
call near ptr _ZN4CPad6GetPadEi
mov bp, word ptr [eax + 0Eh]
push edi
call near ptr _ZN4CPad6GetPadEi
movsx eax, word ptr [eax + 0Ah]
movsx ecx, bp
sub ecx, eax
mov dword ptr [esp + 034h], ecx
add esp, 8
xor ebp, ebp
fild dword ptr [esp + 02Ch]
fmul dword ptr ds:[unk_859a3c]
fstp dword ptr [esp + 02Ch]
loc_6ada46:
cmp word ptr [esi + 022h], -2
jne short loc_6ada6c
fld dword ptr [esp + 02Ch]
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 5
jp short loc_6ada6c
fld dword ptr [esp + 02Ch]
fmul dword ptr ds:[unk_858c24]
fstp dword ptr [esp + 02Ch]
loc_6ada6c:
test byte ptr [esi + 0428h], 010h
mov bl, 040h
jne short loc_6ada87
test byte ptr [esi + 042Bh], bl
je short loc_6ada87
mov dword ptr [esp + 02Ch], 0
loc_6ada87:
mov al, byte ptr [esp + 013h]
test al, al
je short loc_6adaa4
mov dword ptr [esi + 04A0h], 03F800000h
mov dword ptr [esi + 049Ch], ebp
jmp near ptr loc_6adc18
loc_6adaa4:
fld dword ptr [esp + 014h]
fcomp dword ptr ds:[fZero]
fld dword ptr [esp + 014h]
fnstsw ax
test ah, 5
jp short loc_6adabb
fchs
loc_6adabb:
fcomp dword ptr ds:[unk_858c58]
fnstsw ax
test ah, 5
jp near ptr loc_6adb8b
push edi
call near ptr _ZN4CPad6GetPadEi
add esp, 4
mov ecx, eax
call near ptr _ZN4CPad13GetAccelerateEv
movsx edx, ax
mov dword ptr [esp + 018h], edx
fild dword ptr [esp + 018h]
fcomp dword ptr ds:[fTrainPlaneLODDistance]
fnstsw ax
test ah, 041h
jne near ptr loc_6adb7c
push edi
call near ptr _ZN4CPad6GetPadEi
add esp, 4
mov ecx, eax
call near ptr _ZN4CPad8GetBrakeEv
movsx eax, ax
mov dword ptr [esp + 018h], eax
fild dword ptr [esp + 018h]
fcomp dword ptr ds:[fTrainPlaneLODDistance]
fnstsw ax
test ah, 041h
jne short loc_6adb7c
push edi
call near ptr _ZN4CPad6GetPadEi
add esp, 4
mov ecx, eax
call near ptr _ZN4CPad13GetAccelerateEv
movsx ecx, ax
mov dword ptr [esp + 02Ch], ecx
push edi
fild dword ptr [esp + 030h]
fmul dword ptr ds:[unk_859a3c]
fstp dword ptr [esi + 049Ch]
call near ptr _ZN4CPad6GetPadEi
add esp, 4
mov ecx, eax
call near ptr _ZN4CPad8GetBrakeEv
movsx edx, ax
mov dword ptr [esp + 02Ch], edx
mov word ptr [esi + 086Ah], 1
fild dword ptr [esp + 02Ch]
fmul dword ptr ds:[unk_859a3c]
fstp dword ptr [esi + 04A0h]
jmp near ptr loc_6adc18
loc_6adb7c:
mov eax, dword ptr [esp + 02Ch]
mov dword ptr [esi + 049Ch], eax
jmp near ptr loc_6adc12
loc_6adb8b:
fld dword ptr [esp + 014h]
fcomp dword ptr ds:[fZero]
fld dword ptr [esp + 02Ch]
fnstsw ax
fcomp dword ptr ds:[fZero]
test ah, 1
fnstsw ax
jne short loc_6adbc1
test ah, 1
je short loc_6adc08
fld dword ptr [esp + 02Ch]
mov dword ptr [esi + 049Ch], ebp
fchs
fstp dword ptr [esi + 04A0h]
jmp short loc_6adc18
loc_6adbc1:
test ah, 1
jne short loc_6adc08
fld dword ptr [esi + 049Ch]
fcomp dword ptr ds:[unk_858b8c]
fnstsw ax
test ah, 041h
jne short loc_6adbf6
fld dword ptr [esp + 014h]
fcomp dword ptr ds:[unk_86c330]
fnstsw ax
test ah, 041h
jne short loc_6adbf6
mov edx, dword ptr [esp + 02Ch]
mov dword ptr [esi + 049Ch], edx
jmp short loc_6adc12
loc_6adbf6:
mov eax, dword ptr [esp + 02Ch]
mov dword ptr [esi + 049Ch], ebp
mov dword ptr [esi + 04A0h], eax
jmp short loc_6adc18
loc_6adc08:
mov ecx, dword ptr [esp + 02Ch]
mov dword ptr [esi + 049Ch], ecx
loc_6adc12:
mov dword ptr [esi + 04A0h], ebp
loc_6adc18:
fld dword ptr [esi + 049Ch]
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 041h
jne short loc_6adc64
mov eax, dword ptr [esi + 0460h]
cmp eax, ebp
je short loc_6adc64
mov ecx, dword ptr [esi + 014h]
push ebp
add ecx, 010h
mov edi, dword ptr [ecx]
sub esp, 0Ch
mov edx, esp
mov dword ptr [edx], edi
mov edi, dword ptr [ecx + 4]
mov ecx, dword ptr [ecx + 8]
mov dword ptr [edx + 4], edi
push eax
mov dword ptr [edx + 8], ecx
call near ptr _ZN10CGameLogic34IsPlayerAllowedToGoInThisDirectionEP10CPlayerPed7CVectorf
add esp, 014h
test al, al
jne short loc_6adc64
mov dword ptr [esi + 049Ch], ebp
loc_6adc64:
fld dword ptr [esi + 049Ch]
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 5
jp short loc_6adcdb
mov ecx, dword ptr [esi + 0460h]
cmp ecx, ebp
je short loc_6adcdb
mov eax, dword ptr [esi + 014h]
fld dword ptr [eax + 010h]
add eax, 010h
fmul dword ptr ds:[fMinusOne]
push ebp
sub esp, 0Ch
mov edx, esp
fstp dword ptr [esp + 02Ch]
push ecx
fld dword ptr [eax + 4]
fmul dword ptr ds:[fMinusOne]
fstp dword ptr [esp + 034h]
fld dword ptr [eax + 8]
mov eax, dword ptr [esp + 030h]
fmul dword ptr ds:[fMinusOne]
mov dword ptr [edx], eax
mov eax, dword ptr [esp + 034h]
mov dword ptr [edx + 4], eax
fstp dword ptr [esp + 038h]
mov eax, dword ptr [esp + 038h]
mov dword ptr [edx + 8], eax
call near ptr _ZN10CGameLogic34IsPlayerAllowedToGoInThisDirectionEP10CPlayerPed7CVectorf
add esp, 014h
test al, al
jne short loc_6adcdb
mov dword ptr [esi + 049Ch], ebp
loc_6adcdb:
fld dword ptr [esi + 058Ch]
fcomp dword ptr ds:[fZero]
fld dword ptr [esi + 058Ch]
fld st(0)
fmul st(0), st(1)
fnstsw ax
test ah, 1
je short loc_6adcfa
fchs
loc_6adcfa:
mov eax, dword ptr [esi + 0384h]
fstp dword ptr ds:[unk_c1c218]
fstp st(0)
fld dword ptr [eax + 0A0h]
fmul dword ptr ds:[unk_8595ec]
fmul dword ptr ds:[unk_c1c218]
fstp dword ptr [esp + 02Ch]
mov ecx, dword ptr [esp + 02Ch]
mov dword ptr [esi + 0494h], ecx
test byte ptr [eax + 0D0h], bl
je short loc_6add6b
test byte ptr [esi + 0428h], 020h
je short loc_6add59
fld dword ptr ds:[unk_8d3208]
fmul dword ptr [esi + 0498h]
fld dword ptr ds:[fOne]
fsub dword ptr ds:[unk_8d3208]
fmul dword ptr [esp + 02Ch]
fsubp st(1), st(0)
jmp short loc_6add65
loc_6add59:
fld dword ptr ds:[unk_8d3204]
fmul dword ptr [esi + 0498h]
loc_6add65:
fstp dword ptr [esi + 0498h]
loc_6add6b:
test byte ptr [esi + 0429h], 010h
je short loc_6addbc
call near ptr _rand
cdq
mov ecx, 0Ah
idiv ecx
movzx eax, byte ptr [esi + 051Ah]
sub eax, ebp
je near ptr loc_6ade89
dec eax
je short loc_6adda4
dec eax
jne short loc_6addc3
fld dword ptr [esi + 0494h]
fsub dword ptr ds:[g_blendDistInv_]
jmp short loc_6addb0
loc_6adda4:
fld dword ptr [esi + 0494h]
fadd dword ptr ds:[g_blendDistInv_]
loc_6addb0:
cmp dx, 2
fstp dword ptr [esi + 0494h]
jae short loc_6addc3
loc_6addbc:
mov byte ptr [esi + 051Ah], 0
loc_6addc3:
push ebp
call near ptr _ZN4CPad6GetPadEi
add esp, 4
cmp word ptr [eax + 010Eh], bp
je short loc_6addde
cmp dword ptr ds:[_ZN10CGameLogic9SkipStateE], 2
jne short loc_6addf5
loc_6addde:
push ebp
call near ptr _ZN4CPad6GetPadEi
mov cl, byte ptr [eax + 0118h]
add esp, 4
test cl, cl
je near ptr loc_6adeb3
loc_6addf5:
mov bl, byte ptr [esi + 0428h]
or bl, 020h
push -1
mov dword ptr [esi + 04A0h], 03F800000h
mov byte ptr [esi + 0428h], bl
mov dword ptr [esi + 049Ch], ebp
call near ptr _Z13FindPlayerPedi
add esp, 4
mov ecx, eax
call near ptr _ZN10CPlayerPed25KeepAreaAroundPlayerClearEv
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
fsqrt
fstp st(3)
fstp st(0)
fstp st(0)
fcom dword ptr ds:[unk_871254]
fnstsw ax
test ah, 041h
jne short loc_6adeb1
fdivr dword ptr ds:[unk_871254]
fld st(0)
fmul dword ptr [esi + 044h]
fstp dword ptr [esp + 01Ch]
mov edx, dword ptr [esp + 01Ch]
fld st(0)
fmul dword ptr [esi + 048h]
fstp dword ptr [esp + 020h]
mov eax, dword ptr [esp + 020h]
fmul dword ptr [esi + 04Ch]
mov dword ptr [esi + 044h], edx
mov dword ptr [esi + 048h], eax
fstp dword ptr [esp + 024h]
mov ecx, dword ptr [esp + 024h]
mov dword ptr [esi + 04Ch], ecx
jmp short loc_6adeb3
loc_6ade89:
cmp dx, 2
jae short loc_6ade9b
mov byte ptr [esi + 051Ah], 1
jmp near ptr loc_6addc3
loc_6ade9b:
cmp dx, 4
jae near ptr loc_6addc3
mov byte ptr [esi + 051Ah], 2
jmp near ptr loc_6addc3
loc_6adeb1:
fstp st(0)
loc_6adeb3:
test byte ptr [esi + 042Dh], 2
je short loc_6adeda
mov al, byte ptr [esi + 0428h]
and al, 0DFh
mov dword ptr [esi + 04A0h], 03D4CCCCDh
mov byte ptr [esi + 0428h], al
mov dword ptr [esi + 049Ch], ebp
loc_6adeda:
pop edi
pop esi
pop ebp
pop ebx
add esp, 018h
ret 4
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
