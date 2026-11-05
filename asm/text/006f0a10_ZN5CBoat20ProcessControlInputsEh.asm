.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN4CPad13GetAccelerateEv:near
extern _ZN4CPad20GetSteeringLeftRightEv:near
extern _ZN4CPad6GetPadEi:near
extern _ZN4CPad8GetBrakeEv:near
extern _ZN6CTimer12ms_fTimeStepE:byte
extern _ZN7CCamera20m_bUseMouse3rdPersonE:byte
extern _ZN8CVehicle22m_bEnableMouseSteeringE:byte
extern __CIpow:near
extern fMinusOne:byte
extern fOne:byte
extern fZero:byte
extern g_blendDistInv_:byte
extern unk_858b1c:byte
extern unk_858b88:byte
extern unk_858ee4:byte
extern unk_8595ec:byte
extern unk_859a3c:byte
extern unk_87218c:byte
extern unk_872190:byte
extern unk_872194:byte
extern unk_872198:byte
extern unk_b73424:byte
extern unk_c1cc04:byte
public _ZN5CBoat20ProcessControlInputsEh
public loc_6f0a29
public loc_6f0a80
public loc_6f0a97
public loc_6f0a9f
public loc_6f0ae1
public loc_6f0ae7
public loc_6f0b5a
public loc_6f0b7c
public loc_6f0ba8
public loc_6f0bd9
public loc_6f0c08
public loc_6f0c27
public loc_6f0c4e
public loc_6f0c7a
public loc_6f0c9e
public loc_6f0cbb
public loc_6f0cd4
public loc_6f0cd8
.text segment byte public use32 'CODE'
_ZN5CBoat20ProcessControlInputsEh:
push ecx
mov al, byte ptr [esp + 8]
cmp al, 3
push esi
mov esi, ecx
mov byte ptr [esi + 063Dh], al
jbe short loc_6f0a29
mov byte ptr [esi + 063Dh], 3
loc_6f0a29:
push edi
movzx edi, al
push edi
call near ptr _ZN4CPad6GetPadEi
add esp, 4
mov ecx, eax
call near ptr _ZN4CPad8GetBrakeEv
movsx eax, ax
mov dword ptr [esp + 010h], eax
fild dword ptr [esp + 010h]
fmul dword ptr ds:[unk_859a3c]
fsub dword ptr [esi + 04A0h]
fmul dword ptr ds:[unk_858b1c]
fadd dword ptr [esi + 04A0h]
fcom dword ptr ds:[fZero]
fst dword ptr [esi + 04A0h]
fnstsw ax
test ah, 041h
jne short loc_6f0a80
fcom dword ptr ds:[fOne]
fnstsw ax
test ah, 5
jp short loc_6f0a97
loc_6f0a80:
fcom dword ptr ds:[fZero]
fnstsw ax
test ah, 041h
je short loc_6f0a9f
fstp st(0)
fld dword ptr ds:[fZero]
jmp short loc_6f0a9f
loc_6f0a97:
fstp st(0)
fld dword ptr ds:[fOne]
loc_6f0a9f:
fcom dword ptr ds:[g_blendDistInv_]
fst dword ptr [esi + 04A0h]
fnstsw ax
test ah, 5
jp short loc_6f0ae1
push edi
fstp st(0)
mov dword ptr [esi + 04A0h], 0
call near ptr _ZN4CPad6GetPadEi
add esp, 4
mov ecx, eax
call near ptr _ZN4CPad13GetAccelerateEv
movsx ecx, ax
mov dword ptr [esp + 010h], ecx
fild dword ptr [esp + 010h]
fmul dword ptr ds:[unk_859a3c]
jmp short loc_6f0ae7
loc_6f0ae1:
fmul dword ptr ds:[unk_858ee4]
loc_6f0ae7:
fstp dword ptr [esi + 049Ch]
mov al, byte ptr ds:[_ZN7CCamera20m_bUseMouse3rdPersonE]
test al, al
je near ptr loc_6f0c27
mov al, byte ptr ds:[_ZN8CVehicle22m_bEnableMouseSteeringE]
test al, al
je near ptr loc_6f0c27
push edi
call near ptr _ZN4CPad6GetPadEi
fld dword ptr ds:[unk_b73424]
fcomp dword ptr ds:[fZero]
add esp, 4
fnstsw ax
test ah, 044h
jp near ptr loc_6f0ba8
fld dword ptr [esi + 058Ch]
fabs
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 041h
jne short loc_6f0b5a
cmp dword ptr ds:[unk_c1cc04], 2
jne short loc_6f0b5a
push edi
call near ptr _ZN4CPad6GetPadEi
add esp, 4
mov ecx, eax
call near ptr _ZN4CPad20GetSteeringLeftRightEv
test ax, ax
je short loc_6f0ba8
loc_6f0b5a:
push edi
call near ptr _ZN4CPad6GetPadEi
add esp, 4
mov ecx, eax
call near ptr _ZN4CPad20GetSteeringLeftRightEv
test ax, ax
jne short loc_6f0b7c
cmp dword ptr ds:[unk_c1cc04], 2
je near ptr loc_6f0c7a
loc_6f0b7c:
mov edx, dword ptr ds:[_ZN6CTimer12ms_fTimeStepE]
push edi
mov dword ptr [esp + 0Ch], edx
call near ptr _ZN4CPad6GetPadEi
add esp, 4
mov ecx, eax
call near ptr _ZN4CPad20GetSteeringLeftRightEv
movsx eax, ax
neg eax
mov dword ptr [esp + 010h], eax
fild dword ptr [esp + 010h]
jmp near ptr loc_6f0c4e
loc_6f0ba8:
push edi
call near ptr _ZN4CPad6GetPadEi
add esp, 4
cmp word ptr [eax + 02Ch], 0
jne short loc_6f0bd9
push edi
call near ptr _ZN4CPad6GetPadEi
fld dword ptr ds:[unk_b73424]
fmul dword ptr ds:[unk_872190]
add esp, 4
fadd dword ptr [esi + 058Ch]
fstp dword ptr [esi + 058Ch]
loc_6f0bd9:
mov dword ptr ds:[unk_c1cc04], 2
fld dword ptr [esi + 058Ch]
fabs
fcomp dword ptr ds:[unk_872194]
fnstsw ax
test ah, 5
jnp short loc_6f0c08
push edi
call near ptr _ZN4CPad6GetPadEi
add esp, 4
cmp word ptr [eax + 02Ch], 0
je short loc_6f0c7a
loc_6f0c08:
fld dword ptr ds:[unk_872198]
fld dword ptr ds:[_ZN6CTimer12ms_fTimeStepE]
call near ptr __CIpow
fmul dword ptr [esi + 058Ch]
fstp dword ptr [esi + 058Ch]
jmp short loc_6f0c7a
loc_6f0c27:
mov ecx, dword ptr ds:[_ZN6CTimer12ms_fTimeStepE]
push edi
mov dword ptr [esp + 0Ch], ecx
call near ptr _ZN4CPad6GetPadEi
add esp, 4
mov ecx, eax
call near ptr _ZN4CPad20GetSteeringLeftRightEv
movsx edx, ax
neg edx
mov dword ptr [esp + 010h], edx
fild dword ptr [esp + 010h]
loc_6f0c4e:
fmul dword ptr ds:[unk_858b88]
fsub dword ptr [esi + 058Ch]
fmul dword ptr ds:[unk_87218c]
fmul dword ptr [esp + 8]
fadd dword ptr [esi + 058Ch]
fstp dword ptr [esi + 058Ch]
mov dword ptr ds:[unk_c1cc04], 0
loc_6f0c7a:
mov eax, dword ptr [esi + 058Ch]
fld dword ptr ds:[fOne]
mov dword ptr [esp + 010h], eax
fcomp dword ptr [esp + 010h]
pop edi
fnstsw ax
test ah, 5
jp short loc_6f0c9e
fld dword ptr ds:[fOne]
jmp short loc_6f0cbb
loc_6f0c9e:
fld dword ptr [esp + 0Ch]
fld dword ptr ds:[fMinusOne]
fcomp dword ptr [esp + 0Ch]
fnstsw ax
test ah, 041h
jne short loc_6f0cbb
fstp st(0)
fld dword ptr ds:[fMinusOne]
loc_6f0cbb:
fcom dword ptr ds:[fZero]
fst dword ptr [esi + 058Ch]
fld st(0)
fnstsw ax
test ah, 1
jne short loc_6f0cd4
fmulp st(1), st(0)
jmp short loc_6f0cd8
loc_6f0cd4:
fmulp st(1), st(0)
fchs
loc_6f0cd8:
mov ecx, dword ptr [esi + 0384h]
fld dword ptr [ecx + 0A0h]
fmul dword ptr ds:[unk_8595ec]
fmul st(0), st(1)
fstp dword ptr [esi + 0494h]
pop esi
fstp st(0)
pop ecx
ret 4
db 090h,090h,090h,090h,090h,090h,090h
.text ends
end
