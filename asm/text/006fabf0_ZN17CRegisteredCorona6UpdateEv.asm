.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN6CTimer12ms_fTimeStepE:byte
extern _ZN6CWorld21GetIsLineOfSightClearERK7CVectorS2_bbbbbbb:near
extern _ZN8CCoronas10LightsMultE:byte
extern _ZN8CCoronas10NumCoronasE:byte
extern _ZN8CCoronas18SunBlockedByCloudsE:byte
extern _ZN8CCoronas28bChangeBrightnessImmediatelyE:byte
extern __ftol2:near
extern fZero:byte
extern unk_858cc8:byte
extern unk_859934:byte
extern unk_b6f02c:byte
extern unk_b6f03c:byte
public _ZN17CRegisteredCorona6UpdateEv
public loc_6fac01
public loc_6fac20
public loc_6fac35
public loc_6fac43
public loc_6fac48
public loc_6fac7c
public loc_6fac8d
public loc_6facab
public loc_6facb0
public loc_6facc1
public loc_6fad02
public loc_6fad3a
public loc_6fad4e
public loc_6fad84
public loc_6fad8c
public loc_6fad98
public loc_6fadba
public loc_6fadc2
public loc_6faddd
.text segment byte public use32 'CODE'
_ZN17CRegisteredCorona6UpdateEv:
sub esp, 010h
push esi
mov esi, ecx
mov al, byte ptr [esi + 031h]
test al, al
jne short loc_6fac01
mov byte ptr [esi + 02Fh], 0
loc_6fac01:
test byte ptr [esi + 036h], 010h
je short loc_6fac20
mov eax, dword ptr [esi + 038h]
test eax, eax
jne short loc_6fac20
mov dword ptr [esi + 0Ch], 0
dec dword ptr ds:[_ZN8CCoronas10NumCoronasE]
pop esi
add esp, 010h
ret
loc_6fac20:
test byte ptr [esi + 034h], 1
je short loc_6fac8d
mov al, byte ptr ds:[_ZN8CCoronas18SunBlockedByCloudsE]
test al, al
je short loc_6fac35
cmp dword ptr [esi + 0Ch], 2
je short loc_6fac7c
loc_6fac35:
mov eax, dword ptr ds:[unk_b6f03c]
test eax, eax
je short loc_6fac43
add eax, 030h
jmp short loc_6fac48
loc_6fac43:
mov eax, offset unk_b6f02c
loc_6fac48:
mov ecx, dword ptr [eax]
push 0
push 0
push 0
push 0
push 0
mov dword ptr [esp + 01Ch], ecx
mov edx, dword ptr [eax + 4]
push 0
push 1
lea ecx, [esp + 024h]
mov dword ptr [esp + 028h], edx
mov eax, dword ptr [eax + 8]
push ecx
push esi
mov dword ptr [esp + 034h], eax
call near ptr _ZN6CWorld21GetIsLineOfSightClearERK7CVectorS2_bbbbbbb
add esp, 024h
test al, al
jne short loc_6fac8d
loc_6fac7c:
movzx edx, byte ptr [esi + 030h]
mov dword ptr [esp + 4], edx
fild dword ptr [esp + 4]
jmp near ptr loc_6fad98
loc_6fac8d:
test byte ptr [esi + 034h], 2
jne near ptr loc_6fad8c
test byte ptr [esi + 036h], 2
je short loc_6facc1
mov eax, dword ptr ds:[unk_b6f03c]
test eax, eax
je short loc_6facab
add eax, 030h
jmp short loc_6facb0
loc_6facab:
mov eax, offset unk_b6f02c
loc_6facb0:
fld dword ptr [eax + 8]
fcomp dword ptr [esi + 8]
fnstsw ax
test ah, 041h
je near ptr loc_6fad8c
loc_6facc1:
mov al, byte ptr [esi + 030h]
push ebx
mov bl, byte ptr [esi + 02Fh]
db 03Ah,0D8h ; cmp bl, al
jbe short loc_6fad02
movzx ecx, bl
mov dword ptr [esp + 8], ecx
movzx edx, al
fild dword ptr [esp + 8]
fld dword ptr ds:[_ZN6CTimer12ms_fTimeStepE]
mov dword ptr [esp + 8], edx
fmul dword ptr [esi + 028h]
fiadd dword ptr [esp + 8]
fstp dword ptr [esp + 8]
fcom dword ptr [esp + 8]
fnstsw ax
test ah, 5
jnp short loc_6fad3a
fstp st(0)
fld dword ptr [esp + 8]
jmp short loc_6fad3a
loc_6fad02:
jae short loc_6fad4e
movzx ecx, bl
movzx edx, al
mov dword ptr [esp + 8], ecx
fild dword ptr [esp + 8]
mov dword ptr [esp + 8], edx
fild dword ptr [esp + 8]
fld dword ptr ds:[_ZN6CTimer12ms_fTimeStepE]
fmul dword ptr [esi + 028h]
fsubp st(1), st(0)
fstp dword ptr [esp + 8]
fcom dword ptr [esp + 8]
fnstsw ax
test ah, 041h
je short loc_6fad3a
fstp st(0)
fld dword ptr [esp + 8]
loc_6fad3a:
call near ptr __ftol2
mov byte ptr [esi + 030h], al
mov eax, dword ptr ds:[_ZN8CCoronas28bChangeBrightnessImmediatelyE]
test eax, eax
je short loc_6fad4e
mov byte ptr [esi + 030h], bl
loc_6fad4e:
cmp dword ptr [esi + 0Ch], 2
pop ebx
jne short loc_6fadc2
fld dword ptr ds:[_ZN6CTimer12ms_fTimeStepE]
fmul dword ptr ds:[unk_859934]
fsubr dword ptr ds:[_ZN8CCoronas10LightsMultE]
fld dword ptr ds:[unk_858cc8]
fcomp st(1)
fnstsw ax
test ah, 041h
jne short loc_6fad84
fstp st(0)
mov dword ptr ds:[_ZN8CCoronas10LightsMultE], 03F19999Ah
jmp short loc_6fadc2
loc_6fad84:
fstp dword ptr ds:[_ZN8CCoronas10LightsMultE]
jmp short loc_6fadc2
loc_6fad8c:
movzx eax, byte ptr [esi + 030h]
mov dword ptr [esp + 4], eax
fild dword ptr [esp + 4]
loc_6fad98:
fld dword ptr ds:[_ZN6CTimer12ms_fTimeStepE]
fmul dword ptr [esi + 028h]
fsubp st(1), st(0)
fld dword ptr ds:[fZero]
fcomp st(1)
fnstsw ax
test ah, 041h
jne short loc_6fadba
fstp st(0)
fld dword ptr ds:[fZero]
loc_6fadba:
call near ptr __ftol2
mov byte ptr [esi + 030h], al
loc_6fadc2:
mov al, byte ptr [esi + 030h]
test al, al
jne short loc_6faddd
mov al, byte ptr [esi + 035h]
test al, al
jne short loc_6faddd
mov dword ptr [esi + 0Ch], 0
dec dword ptr ds:[_ZN8CCoronas10NumCoronasE]
loc_6faddd:
mov byte ptr [esi + 035h], 0
mov byte ptr [esi + 031h], 0
pop esi
add esp, 010h
ret
db 090h,090h,090h,090h,090h,090h
.text ends
end
