.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern CVector__Add:near
extern CVector__Magnitude:near
extern CVector__MagnitudeSqr:near
extern CVector__Scale:near
extern _Z13FindPlayerPedi:near
extern _ZN10CModelInfo16ms_modelInfoPtrsE:byte
extern _ZN13cTransmission25CalculateGearForSimpleCarEfRh:near
extern _ZN17CVehicleRecording9bUseCarAIE:byte
extern _ZN4CPad14CarGunJustDownEv:near
extern _ZN4CPad6GetPadEi:near
extern _ZN5CBike22DoSoftGroundResistanceERj:near
extern _ZN6CCarAI11UpdateCarAIEP8CVehicle:near
extern _ZN6CStats23GetFatAndMuscleModifierE17eStatModAbilities:near
extern _ZN6CTimer12ms_fTimeStepE:byte
extern _ZN6CWorld7PlayersE:byte
extern _ZN7CEntity15PruneReferencesEv:near
extern _ZN8CCarCtrl16UpdateCarOnRailsEP8CVehicle:near
extern _ZN8CCarCtrl21SteerAICarWithPhysicsEP8CVehicle:near
extern _ZN8CVehicle12ActivateBombEv:near
extern _ZN8CVehicle18DoDriveByShootingsEv:near
extern _ZN8CVehicle20ProcessWheelRotationE11tWheelStateRK7CVectorS3_f:near
extern _ZN9CPhysical14ApplyTurnForceE7CVectorS0_:near
extern _ZN9CPhysical14ProcessControlEv:near
extern _max:near
extern _max_0:near
extern a:byte
extern fZero:byte
extern unk_858b38:byte
extern unk_858b8c:byte
extern unk_858c58:byte
extern unk_b7cf28:byte
public _ZN5CBike9ProcessAIERj
public loc_6bc97d
public loc_6bc994
public loc_6bc9f8
public loc_6bca09
public loc_6bca5a
public loc_6bca68
public loc_6bcafe
public loc_6bcb31
public loc_6bcbc2
public loc_6bcc07
public loc_6bcc1b
public loc_6bcc23
public loc_6bcc50
public loc_6bcc63
public loc_6bcd40
public loc_6bcd51
public loc_6bcd7a
public loc_6bcd9d
public loc_6bcde7
public loc_6bcdfb
public loc_6bce2e
public loc_6bce36
public loc_6bce62
public loc_6bce71
public loc_6bcebc
public loc_6bcee6
public loc_6bcefd
public loc_6bcf29
public loc_6bcf71
public loc_6bcf80
.text segment byte public use32 'CODE'
_ZN5CBike9ProcessAIERj:
sub esp, 030h
push ebx
push ebp
push esi
mov esi, ecx
movsx eax, word ptr [esi + 022h]
mov ebp, dword ptr [eax*4 + _ZN10CModelInfo16ms_modelInfoPtrsE]
mov dl, byte ptr [esi + 03DBh]
mov al, byte ptr [esi + 0424h]
and dl, 0FCh
test al, al
push edi
mov byte ptr [esi + 03DBh], dl
jl short loc_6bc97d
movsx ecx, al
mov al, byte ptr [ecx + _ZN17CVehicleRecording9bUseCarAIE]
test al, al
jne short loc_6bc97d
mov eax, dword ptr [esp + 044h]
add dword ptr [eax], 2
xor al, al
pop edi
pop esi
pop ebp
pop ebx
add esp, 030h
ret 4
loc_6bc97d:
movzx eax, byte ptr [esi + 036h]
shr eax, 3
cmp eax, 0Ch
db 0Fh,087h,0E4h,05h,00h,00h ; ja 0x6bcf71
db 0FFh,024h,085h ; jmp dword ptr [eax*4 + 0x6bcf80]
dd offset loc_6bcf80
loc_6bc994:
mov ebx, dword ptr [esp + 044h]
add dword ptr [ebx], 2
mov al, byte ptr [esi + 0614h]
and al, 0F7h
push -1
mov byte ptr [esi + 0614h], al
call near ptr _Z13FindPlayerPedi
mov ecx, dword ptr [eax + 0530h]
add esp, 4
cmp ecx, 03Dh
je near ptr loc_6bcc23
push -1
call near ptr _Z13FindPlayerPedi
mov ecx, dword ptr [eax + 0530h]
add esp, 4
cmp ecx, 03Ah
je near ptr loc_6bcc23
mov eax, dword ptr [esi + 0460h]
test eax, eax
je short loc_6bca09
cmp dword ptr ds:[_ZN6CWorld7PlayersE], eax
jne short loc_6bc9f8
mov edx, dword ptr [esi]
push 0
mov ecx, esi
call dword ptr [edx + 060h]
jmp short loc_6bca09
loc_6bc9f8:
cmp dword ptr ds:[unk_b7cf28], eax
jne short loc_6bca09
mov eax, dword ptr [esi]
push 1
mov ecx, esi
call dword ptr [eax + 060h]
loc_6bca09:
fld dword ptr [esi + 0650h]
mov ecx, dword ptr [esi + 0384h]
fcomp dword ptr ds:[fZero]
mov edi, dword ptr [esi + 063Ch]
fnstsw ax
test ah, 5
jp near ptr loc_6bcafe
fld dword ptr [edi + 0Ch]
fmul dword ptr [esi + 0650h]
fadd dword ptr [ecx + 018h]
fstp dword ptr [esi + 0A8h]
fld dword ptr [esi + 04A0h]
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 044h
jp short loc_6bca5a
test byte ptr [esi + 0428h], 020h
je short loc_6bca68
loc_6bca5a:
mov al, byte ptr [esi + 0804h]
test al, al
jne near ptr loc_6bcc07
loc_6bca68:
lea ecx, [esi + 044h]
call near ptr CVector__Magnitude
mov edx, dword ptr ds:[a]
push ecx
fstp dword ptr [esp]
push edx
call near ptr _max
fstp dword ptr [esp + 04Ch]
fld dword ptr [esp + 04Ch]
mov eax, dword ptr [esi + 049Ch]
fdiv dword ptr ds:[a]
add esp, 8
push eax
push ecx
fstp dword ptr [esp]
call near ptr _max_0
fadd dword ptr [esi + 049Ch]
fld dword ptr [edi + 010h]
push 0Bh
fmul dword ptr [esi + 090h]
fmul dword ptr [esi + 0650h]
fmul dword ptr [esp + 050h]
fmulp st(1), st(0)
fmul dword ptr ds:[unk_858b8c]
fstp dword ptr [esp + 050h]
call near ptr _ZN6CStats23GetFatAndMuscleModifierE17eStatModAbilities
mov ebp, dword ptr [esi + 014h]
fmul dword ptr [esp + 050h]
lea ecx, [ebp + 010h]
push ecx
lea edx, [esi + 0A4h]
fstp dword ptr [esp + 054h]
push edx
lea eax, [esp + 024h]
push eax
call near ptr CVector__Add
add esp, 018h
add ebp, 020h
push ebp
push ecx
lea ecx, [esp + 024h]
jmp near ptr loc_6bcbc2
loc_6bcafe:
fld dword ptr [edi + 4]
fmul dword ptr [esi + 0650h]
fadd dword ptr [ecx + 018h]
fstp dword ptr [esi + 0A8h]
fld dword ptr [esi + 04A0h]
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 5
jnp short loc_6bcb31
mov al, byte ptr [esi + 0804h]
test al, al
jne near ptr loc_6bcc07
loc_6bcb31:
lea ecx, [esi + 044h]
call near ptr CVector__Magnitude
mov edx, dword ptr ds:[a]
push ecx
fstp dword ptr [esp]
push edx
call near ptr _max
fstp dword ptr [esp + 04Ch]
fld dword ptr [esp + 04Ch]
mov eax, dword ptr [esi + 04A0h]
fdiv dword ptr ds:[a]
add esp, 8
push eax
push ecx
fstp dword ptr [esp]
call near ptr _max_0
fadd dword ptr [esi + 04A0h]
fld dword ptr [edi + 8]
push 0Bh
fmul dword ptr [esi + 090h]
fmul dword ptr [esi + 0650h]
fmul dword ptr [esp + 050h]
fmulp st(1), st(0)
fmul dword ptr ds:[unk_858b8c]
fstp dword ptr [esp + 050h]
call near ptr _ZN6CStats23GetFatAndMuscleModifierE17eStatModAbilities
mov ebp, dword ptr [esi + 014h]
fmul dword ptr [esp + 050h]
lea ecx, [ebp + 010h]
push ecx
lea edx, [esi + 0A4h]
fstp dword ptr [esp + 054h]
push edx
lea eax, [esp + 03Ch]
push eax
call near ptr CVector__Add
add esp, 018h
add ebp, 020h
push ebp
push ecx
lea ecx, [esp + 03Ch]
loc_6bcbc2:
fld dword ptr ds:[_ZN6CTimer12ms_fTimeStepE]
mov edi, eax
fmul dword ptr [esp + 04Ch]
fchs
fstp dword ptr [esp]
push ecx
call near ptr CVector__Scale
mov ecx, dword ptr [edi]
mov edx, esp
mov dword ptr [edx], ecx
mov ecx, dword ptr [edi + 4]
mov dword ptr [edx + 4], ecx
mov ecx, dword ptr [edi + 8]
mov dword ptr [edx + 8], ecx
mov ecx, dword ptr [eax]
sub esp, 0Ch
mov edx, esp
mov dword ptr [edx], ecx
mov ecx, dword ptr [eax + 4]
mov eax, dword ptr [eax + 8]
mov dword ptr [edx + 4], ecx
mov ecx, esi
mov dword ptr [edx + 8], eax
call near ptr _ZN9CPhysical14ApplyTurnForceE7CVectorS0_
loc_6bcc07:
mov ecx, esi
call near ptr _ZN7CEntity15PruneReferencesEv
test byte ptr [esi + 036h], 0F8h
jne short loc_6bcc1b
mov ecx, esi
call near ptr _ZN8CVehicle18DoDriveByShootingsEv
loc_6bcc1b:
push ebx
mov ecx, esi
call near ptr _ZN5CBike22DoSoftGroundResistanceERj
loc_6bcc23:
push 0
call near ptr _ZN4CPad6GetPadEi
add esp, 4
mov ecx, eax
call near ptr _ZN4CPad14CarGunJustDownEv
test ax, ax
je near ptr loc_6bcf71
mov ecx, esi
call near ptr _ZN8CVehicle12ActivateBombEv
mov al, 1
pop edi
pop esi
pop ebp
pop ebx
add esp, 030h
ret 4
loc_6bcc50:
mov eax, dword ptr [esp + 044h]
add dword ptr [eax], 2
mov al, 1
pop edi
pop esi
pop ebp
pop ebx
add esp, 030h
ret 4
loc_6bcc63:
push esi
call near ptr _ZN6CCarAI11UpdateCarAIEP8CVehicle
add esp, 4
mov ecx, esi
call near ptr _ZN9CPhysical14ProcessControlEv
push esi
call near ptr _ZN8CCarCtrl16UpdateCarOnRailsEP8CVehicle
fld dword ptr [esi + 03C8h]
mov cl, byte ptr [esi + 0805h]
fmul dword ptr ds:[unk_858b38]
add esp, 4
lea edx, [esi + 04B4h]
push edx
mov byte ptr [esi + 0806h], cl
mov al, 2
mov byte ptr [esi + 0804h], al
push ecx
mov ecx, dword ptr [esi + 0384h]
fstp dword ptr [esp]
add ecx, 02Ch
mov byte ptr [esi + 0805h], al
call near ptr _ZN13cTransmission25CalculateGearForSimpleCarEfRh
fld dword ptr [ebp + 040h]
mov eax, dword ptr ds:[_ZN6CTimer12ms_fTimeStepE]
fmul dword ptr ds:[unk_858b8c]
push ecx
mov dword ptr [esp + 048h], eax
mov eax, dword ptr [esi + 014h]
fstp dword ptr [esp]
lea edi, [esi + 044h]
push edi
add eax, 010h
push eax
push 0
mov ecx, esi
call near ptr _ZN8CVehicle20ProcessWheelRotationE11tWheelStateRK7CVectorS3_f
fmul dword ptr [esp + 044h]
mov eax, dword ptr [esi + 014h]
add eax, 010h
fadd dword ptr [esi + 0750h]
fstp dword ptr [esi + 0750h]
mov ecx, dword ptr ds:[_ZN6CTimer12ms_fTimeStepE]
fld dword ptr [ebp + 044h]
push ecx
fmul dword ptr ds:[unk_858b8c]
mov dword ptr [esp + 048h], ecx
mov ecx, esi
fstp dword ptr [esp]
push edi
push eax
push 0
call near ptr _ZN8CVehicle20ProcessWheelRotationE11tWheelStateRK7CVectorS3_f
fmul dword ptr [esp + 044h]
test byte ptr [esi + 03DBh], 3
fadd dword ptr [esi + 0754h]
fstp dword ptr [esi + 0754h]
je short loc_6bcd40
mov edx, dword ptr [esi]
mov ecx, esi
call dword ptr [edx + 0D8h]
loc_6bcd40:
mov eax, dword ptr [esi + 0514h]
test eax, eax
jbe short loc_6bcd51
dec eax
mov dword ptr [esi + 0514h], eax
loc_6bcd51:
mov cl, byte ptr [esi + 042Bh]
mov al, byte ptr [esi + 0614h]
and cl, 0DEh
and al, 07Fh
mov byte ptr [esi + 0614h], al
mov byte ptr [esi + 042Bh], cl
mov al, 1
pop edi
pop esi
pop ebp
pop ebx
add esp, 030h
ret 4
loc_6bcd7a:
push esi
call near ptr _ZN6CCarAI11UpdateCarAIEP8CVehicle
push esi
call near ptr _ZN8CCarCtrl21SteerAICarWithPhysicsEP8CVehicle
mov al, byte ptr [esi + 03DBh]
add esp, 8
test al, 3
je short loc_6bcd9d
mov eax, dword ptr [esi]
mov ecx, esi
call dword ptr [eax + 0D8h]
loc_6bcd9d:
mov eax, dword ptr [esp + 044h]
add dword ptr [eax], 2
mov dl, byte ptr [esi + 0614h]
mov cl, byte ptr [esi + 042Ah]
and dl, 07Fh
test cl, 8
mov byte ptr [esi + 0614h], dl
mov al, dl
je short loc_6bcde7
or byte ptr [esi + 0428h], 020h
mov dword ptr [esi + 049Ch], 0
mov dword ptr [esi + 04A0h], 03F800000h
mov al, 1
pop edi
pop esi
pop ebp
pop ebx
add esp, 030h
ret 4
loc_6bcde7:
and al, 0F7h
mov byte ptr [esi + 0614h], al
mov al, 1
pop edi
pop esi
pop ebp
pop ebx
add esp, 030h
ret 4
loc_6bcdfb:
xor edi, edi
lea ecx, [esi + 044h]
mov dword ptr [esi + 04A0h], edi
call near ptr CVector__MagnitudeSqr
fcomp dword ptr ds:[unk_858c58]
mov bl, 020h
mov dl, 010h
fnstsw ax
test ah, 5
jnp short loc_6bce2e
test byte ptr [esi + 0614h], dl
jne short loc_6bce2e
mov al, byte ptr [esi + 0428h]
and al, 0DFh
jmp short loc_6bce36
loc_6bce2e:
mov al, byte ptr [esi + 0428h]
or al, bl
loc_6bce36:
mov byte ptr [esi + 0428h], al
cmp dword ptr [esi + 0460h], edi
mov dword ptr [esi + 049Ch], edi
mov dword ptr [esi + 0514h], edi
mov cl, 8
jne short loc_6bce62
cmp dword ptr [esi + 0464h], edi
jne short loc_6bce62
test byte ptr [esi + 042Ah], cl
je short loc_6bce71
loc_6bce62:
test byte ptr [esi + 0614h], dl
jne short loc_6bce71
mov eax, dword ptr [esp + 044h]
add dword ptr [eax], 2
loc_6bce71:
mov dl, byte ptr [esi + 0614h]
mov al, byte ptr [esi + 042Ah]
and dl, 07Fh
db 084h,0C1h ; test cl, al
mov dword ptr [esi + 0654h], edi
mov dword ptr [esi + 0658h], edi
mov byte ptr [esi + 0614h], dl
je near ptr loc_6bcf71
or byte ptr [esi + 0428h], bl
mov dword ptr [esi + 049Ch], edi
mov dword ptr [esi + 04A0h], 03F800000h
mov al, 1
pop edi
pop esi
pop ebp
pop ebx
add esp, 030h
ret 4
loc_6bcebc:
lea ecx, [esi + 044h]
call near ptr CVector__MagnitudeSqr
fcomp dword ptr ds:[unk_858c58]
fnstsw ax
test ah, 5
jp short loc_6bcee6
or byte ptr [esi + 0428h], 020h
mov dword ptr [esi + 04A0h], 03F800000h
xor eax, eax
jmp short loc_6bcefd
loc_6bcee6:
mov cl, byte ptr [esi + 0428h]
xor eax, eax
and cl, 0DFh
mov dword ptr [esi + 04A0h], eax
mov byte ptr [esi + 0428h], cl
loc_6bcefd:
mov dword ptr [esi + 0494h], eax
mov dword ptr [esi + 049Ch], eax
mov dword ptr [esi + 0514h], eax
mov eax, dword ptr [esp + 044h]
add dword ptr [eax], 2
and byte ptr [esi + 0614h], 07Fh
mov al, 1
pop edi
pop esi
pop ebp
pop ebx
add esp, 030h
ret 4
loc_6bcf29:
mov dl, byte ptr [esi + 0428h]
mov cl, byte ptr [esi + 0614h]
xor eax, eax
or dl, 020h
and cl, 07Fh
mov dword ptr [esi + 04A0h], 03D4CCCCDh
mov byte ptr [esi + 0428h], dl
mov dword ptr [esi + 0494h], eax
mov dword ptr [esi + 049Ch], eax
mov dword ptr [esi + 0514h], eax
mov byte ptr [esi + 0614h], cl
mov dword ptr [esi + 0654h], eax
mov dword ptr [esi + 0658h], eax
loc_6bcf71:
pop edi
pop esi
pop ebp
mov al, 1
pop ebx
add esp, 030h
ret 4
db 08Dh,049h,00h ; lea ecx, [ecx]
loc_6bcf80:
dd offset loc_6bc994
dd offset loc_6bcc50
dd offset loc_6bcc63
dd offset loc_6bcd7a
dd offset loc_6bcdfb
dd offset loc_6bcf29
dd offset loc_6bcf71
dd offset loc_6bcf71
dd offset loc_6bcf71
dd offset loc_6bcebc
dd offset loc_6bcf71
dd offset loc_6bcf71
dd offset loc_6bcd7a
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
.text ends
end
