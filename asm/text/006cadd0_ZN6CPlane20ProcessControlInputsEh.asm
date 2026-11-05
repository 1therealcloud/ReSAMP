.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _Z13FindPlayerPedi:near
extern _ZN10CPlayerPed25KeepAreaAroundPlayerClearEv:near
extern _ZN4CPad11GetLookLeftEv:near
extern _ZN4CPad12GetHandBrakeEv:near
extern _ZN4CPad12GetLookRightEv:near
extern _ZN4CPad13GetAccelerateEv:near
extern _ZN4CPad15GetCarGunUpDownEv:near
extern _ZN4CPad17GetSteeringUpDownEv:near
extern _ZN4CPad20GetSteeringLeftRightEv:near
extern _ZN4CPad6GetPadEi:near
extern _ZN4CPad8GetBrakeEv:near
extern _ZN6CPlane9SetGearUpEv:near
extern _ZN6CTimer12ms_fTimeStepE:byte
extern _ZN7CCamera20m_bUseMouse3rdPersonE:byte
extern _ZN8CVehicle20m_bEnableMouseFlyingE:byte
extern __CIpow:near
extern __ftol2:near
extern fMinusOne:byte
extern fOne:byte
extern fZero:byte
extern unk_85862c:byte
extern unk_858b1c:byte
extern unk_858b88:byte
extern unk_858b8c:byte
extern unk_858cc4:byte
extern unk_858ce8:byte
extern unk_858f9c:byte
extern unk_8595ec:byte
extern unk_859a3c:byte
extern unk_871254:byte
extern unk_871900:byte
extern unk_871904:byte
extern unk_871908:byte
extern unk_87190c:byte
extern unk_871910:byte
extern unk_871a70:byte
extern unk_8d33c4:byte
extern unk_8d33dc:byte
extern unk_b73424:byte
extern unk_b73428:byte
extern unk_c1cc04:byte
public _ZN6CPlane20ProcessControlInputsEh
public loc_6cae83
public loc_6caeba
public loc_6caef1
public loc_6caf6b
public loc_6cafc4
public loc_6caff6
public loc_6cb02b
public loc_6cb0a5
public loc_6cb0c1
public loc_6cb0c7
public loc_6cb0ed
public loc_6cb108
public loc_6cb110
public loc_6cb116
public loc_6cb142
public loc_6cb15d
public loc_6cb165
public loc_6cb16b
public loc_6cb1b1
public loc_6cb1dd
public loc_6cb1f4
public loc_6cb23d
public loc_6cb252
public loc_6cb25a
public loc_6cb281
public loc_6cb2e4
public loc_6cb3e6
public loc_6cb40b
public loc_6cb422
public loc_6cb4a1
public loc_6cb4f3
public loc_6cb587
public loc_6cb5cc
public loc_6cb5ea
public loc_6cb665
public loc_6cb68d
public loc_6cb6f2
public loc_6cb6fc
public loc_6cb7ab
public loc_6cb7ad
.text segment byte public use32 'CODE'
_ZN6CPlane20ProcessControlInputsEh:
sub esp, 014h
push ebx
push ebp
push esi
mov esi, ecx
mov eax, dword ptr [esi + 014h]
fld dword ptr [esi + 04Ch]
fmul dword ptr [eax + 018h]
add eax, 010h
fld dword ptr [esi + 048h]
lea ebx, [esi + 044h]
fmul dword ptr [eax + 4]
push edi
faddp st(1), st(0)
fld dword ptr [ebx]
fmul dword ptr [eax]
mov al, byte ptr ds:[_ZN7CCamera20m_bUseMouse3rdPersonE]
test al, al
faddp st(1), st(0)
fstp dword ptr [esp + 010h]
je near ptr loc_6cb02b
mov al, byte ptr ds:[_ZN8CVehicle20m_bEnableMouseFlyingE]
test al, al
je near ptr loc_6cb02b
movzx edi, byte ptr [esp + 028h]
push edi
call near ptr _ZN4CPad6GetPadEi
add esp, 4
fld dword ptr ds:[unk_b73424]
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 044h
jp near ptr loc_6caf6b
push edi
call near ptr _ZN4CPad6GetPadEi
fld dword ptr ds:[unk_b73428]
fcomp dword ptr ds:[fZero]
add esp, 4
fnstsw ax
test ah, 044h
jp near ptr loc_6caf6b
fld dword ptr [esi + 0990h]
fabs
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 041h
je short loc_6cae83
fld dword ptr [esi + 098Ch]
fabs
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 041h
jne short loc_6caeba
loc_6cae83:
cmp dword ptr ds:[unk_c1cc04], 2
jne short loc_6caeba
push edi
call near ptr _ZN4CPad6GetPadEi
add esp, 4
mov ecx, eax
call near ptr _ZN4CPad20GetSteeringLeftRightEv
test ax, ax
jne short loc_6caeba
push edi
call near ptr _ZN4CPad6GetPadEi
add esp, 4
mov ecx, eax
call near ptr _ZN4CPad17GetSteeringUpDownEv
test ax, ax
je near ptr loc_6caf6b
loc_6caeba:
push edi
call near ptr _ZN4CPad6GetPadEi
add esp, 4
mov ecx, eax
call near ptr _ZN4CPad20GetSteeringLeftRightEv
test ax, ax
jne short loc_6caef1
push edi
call near ptr _ZN4CPad6GetPadEi
add esp, 4
mov ecx, eax
call near ptr _ZN4CPad17GetSteeringUpDownEv
test ax, ax
jne short loc_6caef1
cmp dword ptr ds:[unk_c1cc04], 2
je near ptr loc_6cb0c7
loc_6caef1:
mov eax, dword ptr ds:[_ZN6CTimer12ms_fTimeStepE]
push edi
mov dword ptr ds:[unk_c1cc04], 0
mov dword ptr [esp + 018h], eax
call near ptr _ZN4CPad6GetPadEi
add esp, 4
mov ecx, eax
call near ptr _ZN4CPad20GetSteeringLeftRightEv
movsx ecx, ax
mov dword ptr [esp + 028h], ecx
push edi
fild dword ptr [esp + 02Ch]
fmul dword ptr ds:[unk_858b88]
fsub dword ptr [esi + 0990h]
fmul dword ptr [esp + 018h]
fmul dword ptr ds:[unk_858cc4]
fadd dword ptr [esi + 0990h]
fstp dword ptr [esi + 0990h]
mov edx, dword ptr ds:[_ZN6CTimer12ms_fTimeStepE]
mov dword ptr [esp + 018h], edx
call near ptr _ZN4CPad6GetPadEi
add esp, 4
mov ecx, eax
call near ptr _ZN4CPad17GetSteeringUpDownEv
movsx eax, ax
mov dword ptr [esp + 028h], eax
fild dword ptr [esp + 028h]
jmp near ptr loc_6cb0a5
loc_6caf6b:
push edi
mov dword ptr ds:[unk_c1cc04], 2
call near ptr _ZN4CPad6GetPadEi
add esp, 4
cmp word ptr [eax + 02Ch], 0
jne short loc_6cafc4
push edi
call near ptr _ZN4CPad6GetPadEi
fld dword ptr ds:[unk_b73424]
fmul dword ptr ds:[unk_871908]
push edi
fadd dword ptr [esi + 0990h]
fstp dword ptr [esi + 0990h]
call near ptr _ZN4CPad6GetPadEi
fld dword ptr ds:[unk_b73428]
add esp, 8
fmul dword ptr ds:[unk_871908]
fadd dword ptr [esi + 098Ch]
fstp dword ptr [esi + 098Ch]
loc_6cafc4:
fld dword ptr [esi + 0990h]
fabs
fcomp dword ptr ds:[unk_87190c]
fnstsw ax
test ah, 5
jp short loc_6caff6
fld dword ptr ds:[unk_871910]
fld dword ptr ds:[_ZN6CTimer12ms_fTimeStepE]
call near ptr __CIpow
fmul dword ptr [esi + 0990h]
fstp dword ptr [esi + 0990h]
loc_6caff6:
fld dword ptr [esi + 098Ch]
fabs
fcomp dword ptr ds:[unk_87190c]
fnstsw ax
test ah, 5
jp near ptr loc_6cb0c7
fld dword ptr ds:[unk_871910]
fld dword ptr ds:[_ZN6CTimer12ms_fTimeStepE]
call near ptr __CIpow
fmul dword ptr [esi + 098Ch]
jmp near ptr loc_6cb0c1
loc_6cb02b:
movzx edi, byte ptr [esp + 028h]
mov ecx, dword ptr ds:[_ZN6CTimer12ms_fTimeStepE]
push edi
mov dword ptr ds:[unk_c1cc04], 0
mov dword ptr [esp + 018h], ecx
call near ptr _ZN4CPad6GetPadEi
add esp, 4
mov ecx, eax
call near ptr _ZN4CPad20GetSteeringLeftRightEv
movsx edx, ax
mov dword ptr [esp + 028h], edx
push edi
fild dword ptr [esp + 02Ch]
fmul dword ptr ds:[unk_858b88]
fsub dword ptr [esi + 0990h]
fmul dword ptr [esp + 018h]
fmul dword ptr ds:[unk_858cc4]
fadd dword ptr [esi + 0990h]
fstp dword ptr [esi + 0990h]
mov eax, dword ptr ds:[_ZN6CTimer12ms_fTimeStepE]
mov dword ptr [esp + 018h], eax
call near ptr _ZN4CPad6GetPadEi
add esp, 4
mov ecx, eax
call near ptr _ZN4CPad17GetSteeringUpDownEv
movsx ecx, ax
mov dword ptr [esp + 028h], ecx
fild dword ptr [esp + 028h]
loc_6cb0a5:
fmul dword ptr ds:[unk_858b88]
fsub dword ptr [esi + 098Ch]
fmul dword ptr [esp + 014h]
fmul dword ptr ds:[unk_858cc4]
fadd dword ptr [esi + 098Ch]
loc_6cb0c1:
fstp dword ptr [esi + 098Ch]
loc_6cb0c7:
fld dword ptr [esi + 0990h]
fcomp dword ptr ds:[fMinusOne]
fnstsw ax
test ah, 041h
jne short loc_6cb0ed
fld dword ptr [esi + 0990h]
fcomp dword ptr ds:[fOne]
fnstsw ax
test ah, 5
jp short loc_6cb110
loc_6cb0ed:
fld dword ptr [esi + 0990h]
fcomp dword ptr ds:[fMinusOne]
fnstsw ax
test ah, 041h
jne short loc_6cb108
fld dword ptr [esi + 0990h]
jmp short loc_6cb116
loc_6cb108:
fld dword ptr ds:[fMinusOne]
jmp short loc_6cb116
loc_6cb110:
fld dword ptr ds:[fOne]
loc_6cb116:
fstp dword ptr [esi + 0990h]
fld dword ptr [esi + 098Ch]
fcomp dword ptr ds:[fMinusOne]
fnstsw ax
test ah, 041h
jne short loc_6cb142
fld dword ptr [esi + 098Ch]
fcomp dword ptr ds:[fOne]
fnstsw ax
test ah, 5
jp short loc_6cb165
loc_6cb142:
fld dword ptr [esi + 098Ch]
fcomp dword ptr ds:[fMinusOne]
fnstsw ax
test ah, 041h
jne short loc_6cb15d
fld dword ptr [esi + 098Ch]
jmp short loc_6cb16b
loc_6cb15d:
fld dword ptr ds:[fMinusOne]
jmp short loc_6cb16b
loc_6cb165:
fld dword ptr ds:[fOne]
loc_6cb16b:
mov ebp, 021Bh
fstp dword ptr [esi + 098Ch]
cmp word ptr [esi + 022h], bp
push edi
jne short loc_6cb1f4
mov edx, dword ptr ds:[_ZN6CTimer12ms_fTimeStepE]
mov dword ptr [esp + 018h], edx
call near ptr _ZN4CPad6GetPadEi
add esp, 4
mov ecx, eax
call near ptr _ZN4CPad20GetSteeringLeftRightEv
movsx eax, ax
mov dword ptr [esp + 028h], eax
fild dword ptr [esp + 028h]
fmul dword ptr ds:[unk_858b88]
fsub dword ptr [esi + 0988h]
fmul dword ptr [esp + 014h]
loc_6cb1b1:
fmul dword ptr ds:[unk_858cc4]
fadd dword ptr [esi + 0988h]
fcom dword ptr ds:[fMinusOne]
fst dword ptr [esi + 0988h]
fnstsw ax
test ah, 041h
jne short loc_6cb1dd
fcom dword ptr ds:[fOne]
fnstsw ax
test ah, 5
jp short loc_6cb252
loc_6cb1dd:
fcom dword ptr ds:[fMinusOne]
fnstsw ax
test ah, 041h
je short loc_6cb25a
fstp st(0)
fld dword ptr ds:[fMinusOne]
jmp short loc_6cb25a
loc_6cb1f4:
call near ptr _ZN4CPad6GetPadEi
add esp, 4
mov ecx, eax
call near ptr _ZN4CPad12GetLookRightEv
movzx ecx, al
mov dword ptr [esp + 028h], ecx
push edi
fild dword ptr [esp + 02Ch]
fstp dword ptr [esp + 02Ch]
call near ptr _ZN4CPad6GetPadEi
add esp, 4
mov ecx, eax
call near ptr _ZN4CPad11GetLookLeftEv
test al, al
je short loc_6cb23d
fld dword ptr ds:[fMinusOne]
fsub dword ptr [esi + 0988h]
fmul dword ptr ds:[_ZN6CTimer12ms_fTimeStepE]
jmp near ptr loc_6cb1b1
loc_6cb23d:
fld dword ptr [esp + 028h]
fsub dword ptr [esi + 0988h]
fmul dword ptr ds:[_ZN6CTimer12ms_fTimeStepE]
jmp near ptr loc_6cb1b1
loc_6cb252:
fstp st(0)
fld dword ptr ds:[fOne]
loc_6cb25a:
fstp dword ptr [esi + 0988h]
fld dword ptr ds:[fOne]
fsub dword ptr [esp + 010h]
fld dword ptr ds:[unk_858b1c]
fcomp st(1)
fnstsw ax
test ah, 041h
jne short loc_6cb281
fstp st(0)
fld dword ptr ds:[unk_858b1c]
loc_6cb281:
cmp word ptr [esi + 022h], bp
mov edx, dword ptr [esi + 0384h]
fld dword ptr [edx + 0A0h]
fmul dword ptr ds:[unk_8595ec]
fmul dword ptr [esi + 0988h]
fmul st(0), st(1)
fchs
fstp dword ptr [esi + 0494h]
fstp st(0)
jne short loc_6cb2e4
push edi
call near ptr _ZN4CPad6GetPadEi
add esp, 4
mov ecx, eax
call near ptr _ZN4CPad12GetHandBrakeEv
test ax, ax
je short loc_6cb2e4
fld dword ptr [esi + 0494h]
fmul dword ptr ds:[unk_858ce8]
fstp dword ptr [esi + 0494h]
fld dword ptr [esi + 0988h]
fmul dword ptr ds:[unk_858ce8]
fstp dword ptr [esi + 0988h]
loc_6cb2e4:
push edi
call near ptr _ZN4CPad6GetPadEi
add esp, 4
mov ecx, eax
call near ptr _ZN4CPad13GetAccelerateEv
push edi
movsx ebp, ax
call near ptr _ZN4CPad6GetPadEi
add esp, 4
mov ecx, eax
call near ptr _ZN4CPad8GetBrakeEv
movsx eax, ax
sub ebp, eax
mov dword ptr [esp + 028h], ebp
push edi
fild dword ptr [esp + 02Ch]
fmul dword ptr ds:[unk_859a3c]
fstp dword ptr [esi + 0994h]
call near ptr _ZN4CPad6GetPadEi
add esp, 4
cmp word ptr [eax + 026h], 0
mov ebp, 03F800000h
je near ptr loc_6cb422
cmp word ptr [eax + 056h], 0
jne near ptr loc_6cb422
cmp dword ptr [esi + 07D4h], ebp
jne near ptr loc_6cb422
cmp dword ptr [esi + 07D8h], ebp
jne near ptr loc_6cb422
cmp dword ptr [esi + 07DCh], ebp
jne near ptr loc_6cb422
cmp dword ptr [esi + 07E0h], ebp
jne near ptr loc_6cb422
mov ecx, dword ptr [esi + 0388h]
fld dword ptr [ecx + 030h]
fcomp dword ptr ds:[fOne]
fnstsw ax
test ah, 5
jp near ptr loc_6cb422
cmp word ptr [esi + 022h], 01D0h
je near ptr loc_6cb422
fld dword ptr [esi + 09CCh]
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 044h
jp short loc_6cb3e6
fld dword ptr ds:[_ZN6CTimer12ms_fTimeStepE]
mov byte ptr [esi + 05A5h], 2
fmul dword ptr ds:[unk_871904]
mov byte ptr [esi + 05A6h], 2
mov byte ptr [esi + 05A7h], 2
mov byte ptr [esi + 05A8h], 2
fadd dword ptr [esi + 09CCh]
fstp dword ptr [esi + 09CCh]
jmp near ptr loc_6cb4f3
loc_6cb3e6:
cmp dword ptr [esi + 09CCh], ebp
jne short loc_6cb40b
fld dword ptr ds:[_ZN6CTimer12ms_fTimeStepE]
fmul dword ptr ds:[unk_871904]
fsub dword ptr ds:[fOne]
fstp dword ptr [esi + 09CCh]
jmp near ptr loc_6cb4f3
loc_6cb40b:
fld dword ptr [esi + 09CCh]
fmul dword ptr ds:[fMinusOne]
fstp dword ptr [esi + 09CCh]
jmp near ptr loc_6cb4f3
loc_6cb422:
fld dword ptr [esi + 09CCh]
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 5
jp short loc_6cb4a1
fld dword ptr ds:[_ZN6CTimer12ms_fTimeStepE]
fmul dword ptr ds:[unk_871904]
fadd dword ptr [esi + 09CCh]
fst dword ptr [esi + 09CCh]
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 1
jne near ptr loc_6cb4f3
mov edx, dword ptr [esi + 0384h]
mov dword ptr [esi + 09CCh], 0
fld dword ptr [edx + 010h]
fdiv dword ptr ds:[unk_871900]
mov byte ptr [esi + 05A5h], 0
mov byte ptr [esi + 05A6h], 0
mov byte ptr [esi + 05A7h], 0
mov byte ptr [esi + 05A8h], 0
fmul dword ptr ds:[unk_858b8c]
fstp dword ptr [esi + 098h]
jmp short loc_6cb4f3
loc_6cb4a1:
fld dword ptr [esi + 09CCh]
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 041h
jne short loc_6cb4f3
fld dword ptr [esi + 09CCh]
fcomp dword ptr ds:[fOne]
fnstsw ax
test ah, 5
jp short loc_6cb4f3
fld dword ptr ds:[_ZN6CTimer12ms_fTimeStepE]
fmul dword ptr ds:[unk_871904]
fadd dword ptr [esi + 09CCh]
fst dword ptr [esi + 09CCh]
fcomp dword ptr ds:[fOne]
fnstsw ax
test ah, 1
jne short loc_6cb4f3
mov ecx, esi
call near ptr _ZN6CPlane9SetGearUpEv
loc_6cb4f3:
cmp word ptr [esi + 022h], 0208h
jne near ptr loc_6cb5ea
push edi
call near ptr _ZN4CPad6GetPadEi
add esp, 4
mov ecx, eax
call near ptr _ZN4CPad15GetCarGunUpDownEv
movsx eax, ax
mov dword ptr [esp + 028h], eax
fild dword ptr [esp + 028h]
fabs
fcomp dword ptr ds:[unk_85862c]
fnstsw ax
test ah, 041h
jne near ptr loc_6cb5ea
mov cx, word ptr [esi + 086Ch]
mov word ptr [esi + 086Eh], cx
mov edx, dword ptr ds:[_ZN6CTimer12ms_fTimeStepE]
push edi
mov dword ptr [esp + 018h], edx
call near ptr _ZN4CPad6GetPadEi
add esp, 4
mov ecx, eax
call near ptr _ZN4CPad15GetCarGunUpDownEv
movsx eax, ax
mov dword ptr [esp + 028h], eax
fild dword ptr [esp + 028h]
fmul dword ptr [esp + 014h]
fmul dword ptr ds:[unk_8d33dc]
fmul dword ptr ds:[unk_858b88]
call near ptr __ftol2
movzx edx, word ptr [esi + 086Ch]
movsx ecx, ax
add ecx, edx
jns short loc_6cb587
xor eax, eax
jmp short loc_6cb5cc
loc_6cb587:
mov eax, dword ptr ds:[_ZN6CTimer12ms_fTimeStepE]
push edi
mov dword ptr [esp + 018h], eax
call near ptr _ZN4CPad6GetPadEi
add esp, 4
mov ecx, eax
call near ptr _ZN4CPad15GetCarGunUpDownEv
movsx ecx, ax
mov dword ptr [esp + 028h], ecx
fild dword ptr [esp + 028h]
fmul dword ptr [esp + 014h]
fmul dword ptr ds:[unk_8d33dc]
fmul dword ptr ds:[unk_858b88]
call near ptr __ftol2
movzx edx, word ptr [esi + 086Ch]
movsx eax, ax
add eax, edx
loc_6cb5cc:
movzx ecx, ax
mov word ptr [esi + 086Ch], ax
mov ax, word ptr ds:[unk_8d33c4]
movsx edx, ax
cmp ecx, edx
jle short loc_6cb5ea
mov word ptr [esi + 086Ch], ax
loc_6cb5ea:
mov al, byte ptr [esi + 0428h]
fld dword ptr [esp + 010h]
fcomp dword ptr ds:[fZero]
and al, 0DFh
mov byte ptr [esi + 0428h], al
mov dword ptr [esi + 049Ch], 0
fnstsw ax
test ah, 041h
jne short loc_6cb68d
push edi
call near ptr _ZN4CPad6GetPadEi
add esp, 4
mov ecx, eax
call near ptr _ZN4CPad8GetBrakeEv
test ax, ax
je short loc_6cb68d
fld dword ptr [esp + 010h]
push edi
fcomp dword ptr ds:[unk_858f9c]
fnstsw ax
test ah, 041h
jne short loc_6cb665
call near ptr _ZN4CPad6GetPadEi
add esp, 4
mov ecx, eax
call near ptr _ZN4CPad8GetBrakeEv
movsx eax, ax
mov dword ptr [esp + 028h], eax
fild dword ptr [esp + 028h]
fmul dword ptr ds:[unk_871a70]
fstp dword ptr [esi + 04A0h]
jmp near ptr loc_6cb6fc
loc_6cb665:
call near ptr _ZN4CPad6GetPadEi
add esp, 4
mov ecx, eax
call near ptr _ZN4CPad8GetBrakeEv
movsx ecx, ax
mov dword ptr [esp + 028h], ecx
fild dword ptr [esp + 028h]
fmul dword ptr ds:[unk_859a3c]
fstp dword ptr [esi + 04A0h]
jmp short loc_6cb6fc
loc_6cb68d:
fld dword ptr [ebx + 8]
fld dword ptr [ebx + 4]
fld dword ptr [ebx]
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
fcomp dword ptr ds:[unk_858b1c]
fnstsw ax
test ah, 5
jp short loc_6cb6f2
push edi
call near ptr _ZN4CPad6GetPadEi
add esp, 4
mov ecx, eax
call near ptr _ZN4CPad8GetBrakeEv
db 066h,03Dh,0Ah,00h ; cmp ax, 0xa
jge short loc_6cb6f2
push edi
call near ptr _ZN4CPad6GetPadEi
add esp, 4
mov ecx, eax
call near ptr _ZN4CPad13GetAccelerateEv
db 066h,03Dh,0Ah,00h ; cmp ax, 0xa
jge short loc_6cb6f2
mov dword ptr [esi + 04A0h], 03F000000h
jmp short loc_6cb6fc
loc_6cb6f2:
mov dword ptr [esi + 04A0h], 0
loc_6cb6fc:
push edi
call near ptr _ZN4CPad6GetPadEi
add esp, 4
cmp word ptr [eax + 010Eh], 0
je near ptr loc_6cb7ad
mov al, byte ptr [esi + 0428h]
or al, 020h
push -1
mov dword ptr [esi + 04A0h], ebp
mov byte ptr [esi + 0428h], al
mov dword ptr [esi + 049Ch], 0
call near ptr _Z13FindPlayerPedi
add esp, 4
mov ecx, eax
call near ptr _ZN10CPlayerPed25KeepAreaAroundPlayerClearEv
fld dword ptr [ebx + 8]
fld dword ptr [ebx + 4]
fld dword ptr [ebx]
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
jne short loc_6cb7ab
fdivr dword ptr ds:[unk_871254]
pop edi
pop esi
pop ebp
fld st(0)
fmul dword ptr [ebx]
fstp dword ptr [esp + 0Ch]
mov edx, dword ptr [esp + 0Ch]
fld st(0)
fmul dword ptr [ebx + 4]
fstp dword ptr [esp + 010h]
mov eax, dword ptr [esp + 010h]
fmul dword ptr [ebx + 8]
mov dword ptr [ebx], edx
mov dword ptr [ebx + 4], eax
fstp dword ptr [esp + 014h]
mov ecx, dword ptr [esp + 014h]
mov dword ptr [ebx + 8], ecx
pop ebx
add esp, 014h
ret 4
loc_6cb7ab:
fstp st(0)
loc_6cb7ad:
pop edi
pop esi
pop ebp
pop ebx
add esp, 014h
ret 4
db 090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
