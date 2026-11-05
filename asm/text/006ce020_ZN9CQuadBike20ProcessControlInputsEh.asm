.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN11CAutomobile20ProcessControlInputsEh:near
extern _ZN4CPad17GetSteeringUpDownEv:near
extern _ZN4CPad20GetSteeringLeftRightEv:near
extern _ZN4CPad6GetPadEi:near
extern _ZN6CTimer12ms_fTimeStepE:byte
extern _ZN7CCamera20m_bUseMouse3rdPersonE:byte
extern _ZN8CVehicle22m_bEnableMouseSteeringE:byte
extern __CIpow:near
extern fMinusOne:byte
extern fOne:byte
extern fZero:byte
extern unk_858b88:byte
extern unk_858cc4:byte
extern unk_871ad8:byte
extern unk_871adc:byte
extern unk_871ae0:byte
extern unk_b73424:byte
extern unk_b73428:byte
extern unk_c1cc04:byte
public _ZN9CQuadBike20ProcessControlInputsEh
public loc_6ce0d9
public loc_6ce0fa
public loc_6ce12f
public loc_6ce166
public loc_6ce18b
public loc_6ce1a4
public loc_6ce1ce
public loc_6ce1ea
public loc_6ce1f0
public loc_6ce216
public loc_6ce231
public loc_6ce239
public loc_6ce23f
public loc_6ce262
.text segment byte public use32 'CODE'
_ZN9CQuadBike20ProcessControlInputsEh:
push ecx
push ebx
mov ebx, dword ptr [esp + 0Ch]
push esi
push edi
push ebx
mov esi, ecx
call near ptr _ZN11CAutomobile20ProcessControlInputsEh
mov al, byte ptr ds:[_ZN7CCamera20m_bUseMouse3rdPersonE]
test al, al
je near ptr loc_6ce1a4
mov al, byte ptr ds:[_ZN8CVehicle22m_bEnableMouseSteeringE]
test al, al
je near ptr loc_6ce1a4
movzx edi, bl
push edi
call near ptr _ZN4CPad6GetPadEi
add esp, 4
fld dword ptr ds:[unk_b73424]
mov ebx, 2
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 044h
jp near ptr loc_6ce12f
push edi
call near ptr _ZN4CPad6GetPadEi
fld dword ptr ds:[unk_b73428]
fcomp dword ptr ds:[fZero]
add esp, 4
fnstsw ax
test ah, 044h
jp near ptr loc_6ce12f
fld dword ptr [esi + 058Ch]
fabs
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 041h
jne short loc_6ce0d9
cmp dword ptr ds:[unk_c1cc04], ebx
jne short loc_6ce0d9
push edi
call near ptr _ZN4CPad6GetPadEi
add esp, 4
mov ecx, eax
call near ptr _ZN4CPad20GetSteeringLeftRightEv
test ax, ax
jne short loc_6ce0d9
push edi
call near ptr _ZN4CPad6GetPadEi
add esp, 4
mov ecx, eax
call near ptr _ZN4CPad17GetSteeringUpDownEv
test ax, ax
je short loc_6ce12f
loc_6ce0d9:
push edi
call near ptr _ZN4CPad6GetPadEi
add esp, 4
mov ecx, eax
call near ptr _ZN4CPad17GetSteeringUpDownEv
test ax, ax
jne short loc_6ce0fa
cmp dword ptr ds:[unk_c1cc04], ebx
je near ptr loc_6ce1f0
loc_6ce0fa:
mov eax, dword ptr ds:[_ZN6CTimer12ms_fTimeStepE]
push edi
mov dword ptr ds:[unk_c1cc04], 0
mov dword ptr [esp + 010h], eax
call near ptr _ZN4CPad6GetPadEi
add esp, 4
mov ecx, eax
call near ptr _ZN4CPad17GetSteeringUpDownEv
movsx ecx, ax
neg ecx
mov dword ptr [esp + 014h], ecx
fild dword ptr [esp + 014h]
jmp near ptr loc_6ce1ce
loc_6ce12f:
push edi
mov dword ptr ds:[unk_c1cc04], ebx
call near ptr _ZN4CPad6GetPadEi
add esp, 4
cmp word ptr [eax + 02Ch], 0
jne short loc_6ce166
push edi
call near ptr _ZN4CPad6GetPadEi
fld dword ptr ds:[unk_b73428]
fmul dword ptr ds:[unk_871ad8]
add esp, 4
fadd dword ptr [esi + 099Ch]
fstp dword ptr [esi + 099Ch]
loc_6ce166:
fld dword ptr [esi + 099Ch]
fabs
fcomp dword ptr ds:[unk_871adc]
fnstsw ax
test ah, 5
jnp short loc_6ce18b
push edi
call near ptr _ZN4CPad6GetPadEi
add esp, 4
cmp word ptr [eax + 02Ch], 0
je short loc_6ce1f0
loc_6ce18b:
fld dword ptr ds:[unk_871ae0]
fld dword ptr ds:[_ZN6CTimer12ms_fTimeStepE]
call near ptr __CIpow
fmul dword ptr [esi + 099Ch]
jmp short loc_6ce1ea
loc_6ce1a4:
mov edx, dword ptr ds:[_ZN6CTimer12ms_fTimeStepE]
movzx edi, bl
push edi
mov dword ptr [esp + 010h], edx
call near ptr _ZN4CPad6GetPadEi
add esp, 4
mov ecx, eax
call near ptr _ZN4CPad17GetSteeringUpDownEv
movsx eax, ax
neg eax
mov dword ptr [esp + 014h], eax
fild dword ptr [esp + 014h]
loc_6ce1ce:
fmul dword ptr ds:[unk_858b88]
fsub dword ptr [esi + 099Ch]
fmul dword ptr [esp + 0Ch]
fmul dword ptr ds:[unk_858cc4]
fadd dword ptr [esi + 099Ch]
loc_6ce1ea:
fstp dword ptr [esi + 099Ch]
loc_6ce1f0:
fld dword ptr [esi + 099Ch]
fcomp dword ptr ds:[fMinusOne]
fnstsw ax
test ah, 041h
jne short loc_6ce216
fld dword ptr [esi + 099Ch]
fcomp dword ptr ds:[fOne]
fnstsw ax
test ah, 5
jp short loc_6ce239
loc_6ce216:
fld dword ptr [esi + 099Ch]
fcomp dword ptr ds:[fMinusOne]
fnstsw ax
test ah, 041h
jne short loc_6ce231
fld dword ptr [esi + 099Ch]
jmp short loc_6ce23f
loc_6ce231:
fld dword ptr ds:[fMinusOne]
jmp short loc_6ce23f
loc_6ce239:
fld dword ptr ds:[fOne]
loc_6ce23f:
push edi
fstp dword ptr [esi + 099Ch]
call near ptr _ZN4CPad6GetPadEi
add esp, 4
cmp word ptr [eax + 010Eh], 0
je short loc_6ce262
mov dword ptr [esi + 099Ch], 0
loc_6ce262:
pop edi
pop esi
pop ebx
pop ecx
ret 4
db 090h,090h,090h,090h,090h,090h,090h
.text ends
end
