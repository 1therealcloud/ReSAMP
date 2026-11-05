.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern CEventVehicleDamage__dtor:near
extern CVector__Magnitude:near
extern CVector__OperatorMinus:near
extern CVector__Scale:near
extern CVector__Sub:near
extern CVehicle__GetRandomPassenger:near
extern _CEvent_8710D0__constructor:near
extern _Z13FindPlayerPedi:near
extern _Z17FindPlayerVehicleib:near
extern _ZN10CPlayerPed20SetWantedLevelNoDropEi:near
extern _ZN11CAutomobile28dmgDrawCarCollidingParticlesERK7CVectorf11eWeaponType:near
extern _ZN11CEventGroup3AddER6CEventb:near
extern _ZN14CDamageManager11ApplyDamageEP11CAutomobile10tComponentff:near
extern _ZN14CDamageManager15SetEngineStatusEj:near
extern _ZN18CInterestingEvents3AddENS_5ETypeEP7CEntity:near
extern _ZN21CAEVehicleAudioEntity13AddAudioEventEif:near
extern _ZN4CPad10StartShakeEshj:near
extern _ZN4CPad6GetPadEi:near
extern _ZN4CPed3SayEtjfhhh:near
extern _ZN5CBike19DamageKnockOffRiderEP8CVehicleftP7CEntityR7CVectorS5_:near
extern _ZN5CGame8currAreaE:byte
extern _ZN6CStats21GetPercentageProgressEv:near
extern _ZN6CTimer12ms_fTimeStepE:byte
extern _ZN6CTimer22m_snTimeInMillisecondsE:byte
extern _ZN6CWorld13PlayerInFocusE:byte
extern _ZN7CEntity11GetColModelEv:near
extern _ZN7CEntity17RegisterReferenceEPPS_:near
extern _ZNK14CDamageManager14GetLightStatusE7eLights:near
extern _ZNK14CDamageManager14GetPanelStatusEi:near
extern _ZNK14CDamageManager15GetEngineStatusEv:near
extern __ftol2:near
extern _eh_handler_6a7650:near
extern _rand:near
extern _vmt_CEvent_8710D0:byte
extern dotProduct:near
extern fAircraftMaxHeight:byte
extern fZero:byte
extern g_InterestingEvents:byte
extern sub_4f4f00:near
extern sub_6d1280:near
extern sub_6d5490:near
extern unk_858628:byte
extern unk_858b1c:byte
extern unk_858b40:byte
extern unk_858b48:byte
extern unk_858b8c:byte
extern unk_858b90:byte
extern unk_858c24:byte
extern unk_858c80:byte
extern unk_858c84:byte
extern unk_858ca4:byte
extern unk_858cb0:byte
extern unk_858cc8:byte
extern unk_858cd0:byte
extern unk_858edc:byte
extern unk_858ef4:byte
extern unk_858f40:byte
extern unk_858f48:byte
extern unk_858fc0:byte
extern unk_858fe8:byte
extern unk_859f80:byte
extern unk_85a700:byte
extern unk_85f0a0:byte
extern unk_85f0fc:byte
extern unk_862d68:byte
extern unk_864e30:byte
extern unk_87123c:byte
extern unk_8d3150:byte
extern unk_8d3154:byte
extern unk_8d3158:byte
extern unk_8d31c4:byte
extern unk_8d31c8:byte
extern unk_969164:byte
extern unk_b7ce68:byte
public _ZN11CAutomobile13VehicleDamageEftP7CEntityP7CVectorS3_11eWeaponType
public loc_6a776b
public loc_6a7771
public loc_6a77d0
public loc_6a7840
public loc_6a7879
public loc_6a787b
public loc_6a78ee
public loc_6a78f0
public loc_6a7927
public loc_6a795c
public loc_6a7962
public loc_6a7982
public loc_6a799e
public loc_6a7a59
public loc_6a7a9d
public loc_6a7acd
public loc_6a7af1
public loc_6a7b00
public loc_6a7b31
public loc_6a7b81
public loc_6a7ba9
public loc_6a7bc8
public loc_6a7bd1
public loc_6a7c0a
public loc_6a7c54
public loc_6a7ce3
public loc_6a7d36
public loc_6a7d3d
public loc_6a7d42
public loc_6a7d7d
public loc_6a7d80
public loc_6a7da8
public loc_6a7db5
public loc_6a7dda
public loc_6a7de7
public loc_6a7e0c
public loc_6a7e19
public loc_6a7e3e
public loc_6a7e4f
public loc_6a7e71
public loc_6a7ea3
public loc_6a7f1b
public loc_6a7f1d
public loc_6a7f2e
public loc_6a7f3b
public loc_6a7f60
public loc_6a7f6d
public loc_6a7f92
public loc_6a7fa3
public loc_6a7fc2
public loc_6a8000
public loc_6a801f
public loc_6a803c
public def_6A7BC1
public loc_6a808f
public loc_6a80a4
public loc_6a80b2
public loc_6a80d2
public loc_6a8175
public loc_6a81cc
public loc_6a8217
public loc_6a824e
public loc_6a8252
public loc_6a8254
public loc_6a8259
public loc_6a8296
public loc_6a8298
public loc_6a829d
public loc_6a82aa
public loc_6a82dd
public loc_6a82e5
public loc_6a830f
public loc_6a831b
public loc_6a8325
public loc_6a8354
public loc_6a8398
public loc_6a83ab
public loc_6a83b2
public loc_6a83c8
public loc_6a83d0
public loc_6a83df
public loc_6a8438
public loc_6a845e
public loc_6a8480
public loc_6a8495
public loc_6a84a0
public loc_6a84a3
public jpt_6A7BC1
public loc_6a84e8
.text segment byte public use32 'CODE'
_ZN11CAutomobile13VehicleDamageEftP7CEntityP7CVectorS3_11eWeaponType:
push -1
push offset _eh_handler_6a7650
mov eax, dword ptr fs:[0]
push eax
mov dword ptr fs:[0], esp
sub esp, 054h
push esi
mov esi, ecx
test byte ptr [esi + 042Ah], 020h
mov dword ptr [esp + 0Ch], 03EAA7EFAh
mov dword ptr [esp + 8], 041C80000h
db 0Fh,084h,01Bh,0Eh,00h,00h ; je 0x6a84a3
fld dword ptr [esp + 068h]
push ebx
fcomp dword ptr ds:[fZero]
push ebp
push edi
fnstsw ax
test ah, 044h
db 0Fh,08Ah,031h,05h,00h,00h ; jp 0x6a7bd1
fld dword ptr [esi + 08Ch]
mov eax, dword ptr [esi + 0D8h]
fmul dword ptr ds:[unk_87123c]
mov cx, word ptr [esi + 0F8h]
mov edi, dword ptr [esi + 0DCh]
mov dword ptr [esp + 074h], eax
mov eax, dword ptr [esi + 014h]
fmul dword ptr ds:[unk_858fe8]
lea ebx, [esi + 0ECh]
lea ebp, [esi + 0E0h]
fstp dword ptr [esp + 014h]
mov word ptr [esp + 078h], cx
fld dword ptr [eax + 028h]
mov dword ptr [esp + 018h], 03F800000h
fcomp dword ptr ds:[fZero]
mov dword ptr [esp + 080h], ebx
mov dword ptr [esp + 084h], ebp
fnstsw ax
test ah, 5
jp short loc_6a7771
push 0
push -1
call near ptr _Z17FindPlayerVehicleib
add esp, 8
cmp esi, eax
je short loc_6a7771
test byte ptr [esi + 0868h], 8
db 0Fh,085h,07Ch,0Dh,00h,00h ; jne 0x6a84a0
mov al, byte ptr [esi + 036h]
shr al, 3
cmp al, 8
db 0Fh,084h,06Eh,0Dh,00h,00h ; je 0x6a84a0
mov ecx, dword ptr [esi + 040h]
test ch, 1
db 0Fh,085h,062h,0Dh,00h,00h ; jne 0x6a84a0
cmp al, 5
je short loc_6a7771
fld dword ptr ds:[_ZN6CTimer12ms_fTimeStepE]
fmul dword ptr ds:[unk_858b90]
fsubr dword ptr [esi + 04C0h]
fld dword ptr ds:[fZero]
fcomp st(1)
fnstsw ax
test ah, 041h
jne short loc_6a776b
fstp st(0)
fld dword ptr ds:[fZero]
loc_6a776b:
fstp dword ptr [esi + 04C0h]
loc_6a7771:
fld dword ptr [esp + 074h]
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 044h
db 0Fh,08Bh,01Ah,0Dh,00h,00h ; jnp 0x6a84a0
test dword ptr [esi + 040h], 0100000h
db 0Fh,085h,0Dh,0Dh,00h,00h ; jne 0x6a84a0
cmp dword ptr [esi + 0594h], 2
jne short loc_6a77d0
mov eax, dword ptr [esi + 0DCh]
mov edx, dword ptr [esi + 0D8h]
xor ecx, ecx
mov cx, word ptr [esi + 0F8h]
push ebp
push ebx
push eax
mov eax, edx
mov dword ptr [esp + 088h], edx
push ecx
push eax
push esi
call near ptr _ZN5CBike19DamageKnockOffRiderEP8CVehicleftP7CEntityR7CVectorS5_
add esp, 018h
test al, al
db 0Fh,085h,0D0h,0Ch,00h,00h ; jne 0x6a84a0
loc_6a77d0:
mov eax, dword ptr [esi + 014h]
fld dword ptr [eax + 018h]
mov cl, byte ptr [esi + 036h]
fmul dword ptr [ebp + 8]
and cl, 0F8h
cmp cl, 018h
fld dword ptr [eax + 014h]
fmul dword ptr [ebp + 4]
faddp st(1), st(0)
fld dword ptr [eax + 010h]
fmul dword ptr [ebp]
faddp st(1), st(0)
jne short loc_6a7840
cmp byte ptr [esi + 04A4h], 2
je short loc_6a7840
fld dword ptr ds:[unk_8d31c8]
fchs
fld st(1)
fcompp
fnstsw ax
test ah, 5
jp short loc_6a7840
fld dword ptr [esp + 074h]
fdiv dword ptr [esi + 08Ch]
fcomp dword ptr ds:[unk_8d31c4]
fnstsw ax
test ah, 041h
jne short loc_6a7840
mov byte ptr [esi + 03BBh], 013h
mov edx, dword ptr ds:[_ZN6CTimer22m_snTimeInMillisecondsE]
add edx, 0FA0h
mov dword ptr [esi + 03BCh], edx
loc_6a7840:
mov eax, dword ptr ds:[_ZN5CGame8currAreaE]
test eax, eax
je short loc_6a7879
fabs
fcomp dword ptr ds:[unk_8d31c8]
fnstsw ax
test ah, 041h
jne short loc_6a787b
test edi, edi
je near ptr loc_6a7927
mov al, byte ptr [edi + 036h]
and al, 7
cmp al, 2
jne short loc_6a787b
fld dword ptr [esp + 074h]
fmul dword ptr ds:[unk_864e30]
fstp dword ptr [esp + 074h]
jmp short loc_6a787b
loc_6a7879:
fstp st(0)
loc_6a787b:
test edi, edi
je near ptr loc_6a7927
mov cl, byte ptr [edi + 036h]
and cl, 7
cmp cl, 3
jne short loc_6a78f0
test byte ptr [edi + 046Ch], 1
je short loc_6a78f0
mov eax, dword ptr [edi + 014h]
mov edx, dword ptr [edi + 04DCh]
push ebp
add eax, 010h
push eax
push edx
lea eax, [esp + 028h]
push eax
call near ptr CVector__Scale
add esp, 0Ch
push eax
call near ptr dotProduct
fcom dword ptr ds:[fZero]
add esp, 8
fnstsw ax
test ah, 5
jp short loc_6a78ee
fmul dword ptr [edi + 08Ch]
fadd dword ptr [esp + 074h]
fld dword ptr ds:[fZero]
fcomp st(1)
fnstsw ax
test ah, 041h
db 0Fh,085h,0E2h,02h,00h,00h ; jne 0x6a7bc8
mov dword ptr [esp + 074h], 0
loc_6a78ee:
fstp st(0)
loc_6a78f0:
test edi, edi
je short loc_6a7927
mov al, byte ptr [edi + 036h]
and al, 7
cmp al, 1
jne short loc_6a7927
mov eax, dword ptr [esi + 014h]
fld dword ptr [eax + 028h]
fmul dword ptr [ebp + 8]
fld dword ptr [eax + 024h]
fmul dword ptr [ebp + 4]
faddp st(1), st(0)
fld dword ptr [ebp]
fmul dword ptr [eax + 020h]
faddp st(1), st(0)
fcomp dword ptr ds:[unk_858cc8]
fnstsw ax
test ah, 041h
db 0Fh,084h,079h,0Bh,00h,00h ; je 0x6a84a0
loc_6a7927:
test byte ptr [esi + 036h], 0F8h
je short loc_6a7962
test dword ptr [esi + 040h], 0400000h
je short loc_6a795c
test edi, edi
je short loc_6a795c
push -1
call near ptr _Z13FindPlayerPedi
add esp, 4
cmp edi, eax
je short loc_6a795c
push 0
push -1
call near ptr _Z17FindPlayerVehicleib
add esp, 8
cmp edi, eax
db 0Fh,085h,044h,0Bh,00h,00h ; jne 0x6a84a0
loc_6a795c:
test byte ptr [esi + 036h], 0F8h
jne short loc_6a7982
loc_6a7962:
call near ptr _ZN6CStats21GetPercentageProgressEv
fcomp dword ptr ds:[unk_858628]
fnstsw ax
test ah, 1
jne short loc_6a7982
fld dword ptr [esp + 074h]
fmul dword ptr ds:[unk_858b8c]
fstp dword ptr [esp + 074h]
loc_6a7982:
test edi, edi
je short loc_6a799e
cmp edi, dword ptr [esi + 04C4h]
db 0Fh,084h,0Eh,0Bh,00h,00h ; je 0x6a84a0
cmp edi, dword ptr [esi + 04C8h]
db 0Fh,084h,02h,0Bh,00h,00h ; je 0x6a84a0
loc_6a799e:
fld dword ptr [esp + 074h]
fcomp dword ptr [esp + 014h]
fnstsw ax
test ah, 041h
db 0Fh,085h,02Eh,0Ah,00h,00h ; jne 0x6a83df
mov cl, byte ptr [esi + 036h]
and cl, 0F8h
cmp cl, 028h
db 0Fh,084h,01Fh,0Ah,00h,00h ; je 0x6a83df
test byte ptr [esi + 0428h], 1
je near ptr loc_6a7a59
push 0
push -1
call near ptr _Z17FindPlayerVehicleib
add esp, 8
test eax, eax
je short loc_6a7a59
push 0
push -1
call near ptr _Z17FindPlayerVehicleib
add esp, 8
cmp edi, eax
jne short loc_6a7a59
mov dl, byte ptr [esi + 036h]
and dl, 0F8h
cmp dl, 020h
je short loc_6a7a59
push 0
push -1
call near ptr _Z17FindPlayerVehicleib
add esp, 8
lea ecx, [esi + 044h]
mov ebp, eax
call near ptr CVector__Magnitude
fstp dword ptr [esp + 07Ch]
lea ecx, [ebp + 044h]
call near ptr CVector__Magnitude
fcomp dword ptr [esp + 07Ch]
fnstsw ax
test ah, 1
jne short loc_6a7a59
push 0
push -1
call near ptr _Z17FindPlayerVehicleib
add esp, 8
lea ecx, [eax + 044h]
call near ptr CVector__Magnitude
fcomp dword ptr ds:[unk_858b1c]
fnstsw ax
test ah, 041h
jne short loc_6a7a59
push 1
push -1
call near ptr _Z13FindPlayerPedi
add esp, 4
mov ecx, eax
call near ptr _ZN10CPlayerPed20SetWantedLevelNoDropEi
loc_6a7a59:
test byte ptr [esi + 036h], 0F8h
jne short loc_6a7acd
fld dword ptr [esp + 074h]
fcomp dword ptr ds:[unk_858b40]
fnstsw ax
test ah, 041h
jne short loc_6a7acd
fld dword ptr [esp + 074h]
fdiv dword ptr [esi + 08Ch]
fmul dword ptr ds:[fAircraftMaxHeight]
fadd dword ptr ds:[unk_858628]
fld dword ptr ds:[unk_859f80]
fcomp st(1)
fnstsw ax
test ah, 5
jp short loc_6a7a9d
fstp st(0)
fld dword ptr ds:[unk_859f80]
loc_6a7a9d:
call near ptr __ftol2
mov byte ptr [esp + 07Ch], al
movzx ecx, al
mov eax, 09C40h
cdq
idiv ecx
mov edx, dword ptr [esp + 07Ch]
push 07D0h
push edx
push eax
push 0
call near ptr _ZN4CPad6GetPadEi
add esp, 4
mov ecx, eax
call near ptr _ZN4CPad10StartShakeEshj
loc_6a7acd:
test edi, edi
je short loc_6a7af1
mov al, byte ptr [edi + 036h]
and al, 7
cmp al, 2
jne short loc_6a7af1
lea eax, [esi + 050Ch]
push eax
mov ecx, edi
mov byte ptr [esi + 0508h], 031h
mov dword ptr [eax], edi
call near ptr _ZN7CEntity17RegisterReferenceEPPS_
loc_6a7af1:
xor edi, edi
lea ebp, [esi + 05A0h]
db 08Dh,0A4h,024h,00h,00h,00h,00h ; lea esp, [esp]
loc_6a7b00:
push edi
mov ecx, ebp
call near ptr _ZNK14CDamageManager14GetLightStatusE7eLights
mov dword ptr [esp + edi*4 + 034h], eax
inc edi
cmp edi, 4
jl short loc_6a7b00
test byte ptr [esi + 036h], 0F8h
jne short loc_6a7b31
movzx ecx, byte ptr ds:[_ZN6CWorld13PlayerInFocusE]
mov edx, dword ptr ds:[_ZN6CTimer22m_snTimeInMillisecondsE]
imul ecx, ecx, 0190h
mov dword ptr [ecx + unk_b7ce68], edx
loc_6a7b31:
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
fstp dword ptr [esp + 07Ch]
fstp st(0)
fstp st(0)
fstp st(0)
fld dword ptr [esp + 07Ch]
fcomp dword ptr ds:[unk_858fc0]
fnstsw ax
test ah, 041h
jne short loc_6a7b81
mov eax, dword ptr [esp + 088h]
fld dword ptr [esp + 018h]
fmul dword ptr [esp + 074h]
push eax
push ecx
mov ecx, esi
fstp dword ptr [esp]
push ebx
call near ptr _ZN11CAutomobile28dmgDrawCarCollidingParticlesERK7CVectorf11eWeaponType
loc_6a7b81:
mov eax, dword ptr [esi + 014h]
fld dword ptr [eax + 028h]
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 041h
je short loc_6a7ba9
fld dword ptr [esp + 07Ch]
fcomp dword ptr ds:[unk_858c24]
fnstsw ax
test ah, 041h
db 0Fh,085h,09Bh,04h,00h,00h ; jne 0x6a8044
loc_6a7ba9:
movzx eax, word ptr [esp + 078h]
xor ebx, ebx
dec eax
cmp eax, 012h
db 0Fh,087h,08Ah,04h,00h,00h ; ja 0x6a8044
db 0Fh,0B6h,088h ; movzx ecx, byte ptr [eax + 0x6a84e8]
dd offset loc_6a84e8
db 0FFh,024h,08Dh ; jmp dword ptr [ecx*4 + 0x6a84b8]
dd offset jpt_6A7BC1
loc_6a7bc8:
fstp dword ptr [esp + 074h]
db 0E9h,01Fh,0FDh,0FFh,0FFh ; jmp 0x6a78f0
loc_6a7bd1:
mov edx, dword ptr [esp + 088h]
mov edi, dword ptr [esp + 07Ch]
lea ecx, [esp + 013h]
push ecx
push edx
push edi
mov ecx, esi
mov byte ptr [esp + 01Fh], 0
call near ptr sub_6d1280
test al, al
je near ptr loc_6a84a0
mov ebp, dword ptr [esp + 084h]
mov ebx, dword ptr [esp + 080h]
db 0E9h,0E6h,0FCh,0FFh,0FFh ; jmp 0x6a78f0
loc_6a7c0a:
mov edx, dword ptr [esi + 0384h]
fld dword ptr [esp + 074h]
mov eax, dword ptr [edx + 0C8h]
fmul dword ptr ds:[unk_858b90]
push eax
push ecx
fstp dword ptr [esp]
push 010h
push esi
mov ecx, ebp
call near ptr _ZN14CDamageManager11ApplyDamageEP11CAutomobile10tComponentff
mov edi, dword ptr [esi + 014h]
mov ecx, dword ptr [esp + 084h]
push edi
push ecx
call near ptr dotProduct
fstp dword ptr [esp + 08Ch]
add esp, 8
test edi, edi
lea eax, [edi + 030h]
jne short loc_6a7c54
lea eax, [esi + 4]
loc_6a7c54:
mov edx, dword ptr [esp + 080h]
push edi
push eax
push edx
lea eax, [esp + 028h]
push eax
call near ptr CVector__Sub
add esp, 0Ch
push eax
call near ptr dotProduct
fstp dword ptr [esp + 088h]
add esp, 8
mov ecx, esi
call near ptr _ZN7CEntity11GetColModelEv
fld dword ptr [esp + 080h]
fdiv dword ptr [eax + 0Ch]
fst dword ptr [esp + 080h]
fcomp dword ptr ds:[unk_858cb0]
fnstsw ax
test ah, 041h
je near ptr loc_6a7d3d
fld dword ptr [esp + 080h]
fcomp dword ptr ds:[unk_858b8c]
fnstsw ax
test ah, 041h
jne short loc_6a7ce3
fld dword ptr [esp + 084h]
fcomp dword ptr ds:[unk_858f40]
fnstsw ax
test ah, 5
jp short loc_6a7ce3
fld dword ptr ds:[unk_8d3158]
fmul dword ptr [esi + 08Ch]
fcomp dword ptr [esp + 074h]
fnstsw ax
test ah, 5
jnp short loc_6a7d3d
loc_6a7ce3:
fld dword ptr [esp + 080h]
fcomp dword ptr ds:[unk_858cd0]
fnstsw ax
test ah, 5
jnp short loc_6a7d36
fld dword ptr [esp + 080h]
fcomp dword ptr ds:[unk_858f40]
fnstsw ax
test ah, 5
jp short loc_6a7d42
fld dword ptr [esp + 084h]
fcomp dword ptr ds:[unk_858b8c]
fnstsw ax
test ah, 041h
jne short loc_6a7d42
fld dword ptr ds:[unk_8d3158]
fmul dword ptr [esi + 08Ch]
fcomp dword ptr [esp + 074h]
fnstsw ax
test ah, 5
jp short loc_6a7d42
loc_6a7d36:
mov ebx, 4
jmp short loc_6a7d42
loc_6a7d3d:
mov ebx, 8
loc_6a7d42:
push 5
mov ecx, ebp
call near ptr _ZNK14CDamageManager14GetPanelStatusEi
cmp eax, 1
jb short loc_6a7d80
fld dword ptr ds:[unk_8d3150]
fmul dword ptr [esi + 08Ch]
fcomp dword ptr [esp + 074h]
fnstsw ax
test ah, 5
jnp short loc_6a7d7d
cmp dword ptr [esp + 088h], 02Fh
jge short loc_6a7d80
call near ptr _rand
and eax, 3
test al, al
jne short loc_6a7d80
loc_6a7d7d:
or ebx, 1
loc_6a7d80:
push 5
mov ecx, ebp
call near ptr _ZNK14CDamageManager14GetPanelStatusEi
cmp eax, 2
jb short loc_6a7da8
fld dword ptr ds:[unk_8d3154]
fmul dword ptr [esi + 08Ch]
fcomp dword ptr [esp + 074h]
fnstsw ax
test ah, 5
jp short loc_6a7da8
or ebx, 2
loc_6a7da8:
test ebx, ebx
je near ptr def_6A7BC1
test bl, 1
je short loc_6a7dda
loc_6a7db5:
mov ecx, dword ptr [esi + 0384h]
fld dword ptr [esp + 074h]
mov edx, dword ptr [ecx + 0C8h]
fmul dword ptr ds:[unk_858b90]
push edx
push ecx
fstp dword ptr [esp]
push 5
push esi
mov ecx, ebp
call near ptr _ZN14CDamageManager11ApplyDamageEP11CAutomobile10tComponentff
loc_6a7dda:
test ebx, ebx
je near ptr def_6A7BC1
test bl, 4
je short loc_6a7e0c
loc_6a7de7:
mov eax, dword ptr [esi + 0384h]
fld dword ptr [esp + 074h]
mov ecx, dword ptr [eax + 0C8h]
fmul dword ptr ds:[unk_858b90]
push ecx
push ecx
fstp dword ptr [esp]
push 0Bh
push esi
mov ecx, ebp
call near ptr _ZN14CDamageManager11ApplyDamageEP11CAutomobile10tComponentff
loc_6a7e0c:
test ebx, ebx
je near ptr def_6A7BC1
test bl, 8
je short loc_6a7e3e
loc_6a7e19:
mov edx, dword ptr [esi + 0384h]
fld dword ptr [esp + 074h]
mov eax, dword ptr [edx + 0C8h]
fmul dword ptr ds:[unk_858b90]
push eax
push ecx
fstp dword ptr [esp]
push 0Ch
push esi
mov ecx, ebp
call near ptr _ZN14CDamageManager11ApplyDamageEP11CAutomobile10tComponentff
loc_6a7e3e:
test ebx, ebx
je near ptr def_6A7BC1
test bl, 2
je near ptr def_6A7BC1
loc_6a7e4f:
mov ecx, dword ptr [esi + 0384h]
fld dword ptr [esp + 074h]
mov edx, dword ptr [ecx + 0C8h]
fmul dword ptr ds:[unk_858b90]
push edx
push ecx
fstp dword ptr [esp]
push 0Fh
jmp near ptr loc_6a803c
loc_6a7e71:
mov eax, dword ptr [esi + 0384h]
fld dword ptr [esp + 074h]
mov ecx, dword ptr [eax + 0C8h]
fmul dword ptr ds:[unk_858b90]
push ecx
push ecx
fstp dword ptr [esp]
push 011h
push esi
mov ecx, ebp
call near ptr _ZN14CDamageManager11ApplyDamageEP11CAutomobile10tComponentff
mov eax, dword ptr [esi + 014h]
test eax, eax
lea ecx, [eax + 030h]
jne short loc_6a7ea3
lea ecx, [esi + 4]
loc_6a7ea3:
mov edx, dword ptr [esp + 080h]
push eax
push ecx
push edx
lea eax, [esp + 034h]
push eax
call near ptr CVector__Sub
add esp, 0Ch
push eax
call near ptr dotProduct
fstp dword ptr [esp + 088h]
add esp, 8
mov ecx, esi
call near ptr _ZN7CEntity11GetColModelEv
fld dword ptr [esp + 080h]
mov cl, byte ptr [esi + 0429h]
fdiv dword ptr [eax + 0Ch]
and cl, 1
je near ptr loc_6a7fc2
fcom dword ptr ds:[unk_858b1c]
fnstsw ax
test ah, 041h
jne near ptr loc_6a7fc2
fld dword ptr ds:[unk_8d3158]
fmul dword ptr [esi + 08Ch]
fcomp dword ptr [esp + 074h]
fnstsw ax
test ah, 5
jp near ptr loc_6a7fc2
mov ebx, 040h
loc_6a7f1b:
fstp st(0)
loc_6a7f1d:
push 6
mov ecx, ebp
call near ptr _ZNK14CDamageManager14GetPanelStatusEi
cmp eax, 2
jae short loc_6a7f2e
or ebx, 010h
loc_6a7f2e:
test ebx, ebx
je near ptr def_6A7BC1
test bl, 010h
je short loc_6a7f60
loc_6a7f3b:
mov ecx, dword ptr [esi + 0384h]
fld dword ptr [esp + 074h]
mov edx, dword ptr [ecx + 0C8h]
fmul dword ptr ds:[unk_858b90]
push edx
push ecx
fstp dword ptr [esp]
push 6
push esi
mov ecx, ebp
call near ptr _ZN14CDamageManager11ApplyDamageEP11CAutomobile10tComponentff
loc_6a7f60:
test ebx, ebx
je near ptr def_6A7BC1
test bl, 020h
je short loc_6a7f92
loc_6a7f6d:
mov eax, dword ptr [esi + 0384h]
fld dword ptr [esp + 074h]
mov ecx, dword ptr [eax + 0C8h]
fmul dword ptr ds:[unk_858b90]
push ecx
push ecx
fstp dword ptr [esp]
push 9
push esi
mov ecx, ebp
call near ptr _ZN14CDamageManager11ApplyDamageEP11CAutomobile10tComponentff
loc_6a7f92:
test ebx, ebx
je near ptr def_6A7BC1
test bl, 040h
je near ptr def_6A7BC1
loc_6a7fa3:
mov edx, dword ptr [esi + 0384h]
fld dword ptr [esp + 074h]
mov eax, dword ptr [edx + 0C8h]
fmul dword ptr ds:[unk_858b90]
push eax
push ecx
fstp dword ptr [esp]
push 0Ah
jmp short loc_6a803c
loc_6a7fc2:
test cl, cl
je near ptr loc_6a7f1b
fcomp dword ptr ds:[unk_858ef4]
fnstsw ax
test ah, 5
jp near ptr loc_6a7f1d
fld dword ptr ds:[unk_8d3158]
fmul dword ptr [esi + 08Ch]
fcomp dword ptr [esp + 074h]
fnstsw ax
test ah, 5
jp near ptr loc_6a7f1d
mov ebx, 020h
jmp near ptr loc_6a7f1d
loc_6a8000:
mov ecx, dword ptr [esi + 0384h]
fld dword ptr [esp + 074h]
mov edx, dword ptr [ecx + 0C8h]
fmul dword ptr ds:[unk_858b90]
push edx
push ecx
fstp dword ptr [esp]
push 7
jmp short loc_6a803c
loc_6a801f:
mov eax, dword ptr [esi + 0384h]
fld dword ptr [esp + 074h]
mov ecx, dword ptr [eax + 0C8h]
fmul dword ptr ds:[unk_858b90]
push ecx
push ecx
fstp dword ptr [esp]
push 8
loc_6a803c:
mov ecx, ebp
push esi
call near ptr _ZN14CDamageManager11ApplyDamageEP11CAutomobile10tComponentff
def_6A7BC1:
fld dword ptr [esp + 074h]
mov edx, dword ptr [esi + 0384h]
fsub dword ptr [esp + 014h]
mov cx, word ptr [esi + 022h]
cmp cx, 01ACh
fmul dword ptr [edx + 0C8h]
fmul dword ptr ds:[unk_858cc8]
fmul dword ptr [esp + 018h]
fstp dword ptr [esp + 074h]
jne short loc_6a808f
mov eax, dword ptr [esi + 0DCh]
test eax, eax
je short loc_6a808f
test byte ptr [eax + 036h], 0F8h
jne short loc_6a808f
fld dword ptr [esp + 074h]
fmul dword ptr ds:[unk_858f48]
fstp dword ptr [esp + 074h]
loc_6a808f:
cmp cx, 01D1h
je short loc_6a80a4
cmp cx, 01F5h
je short loc_6a80a4
cmp cx, 0234h
jne short loc_6a80b2
loc_6a80a4:
fld dword ptr [esp + 074h]
fmul dword ptr ds:[unk_858ca4]
fstp dword ptr [esp + 074h]
loc_6a80b2:
mov ebp, dword ptr [esi + 0DCh]
test ebp, ebp
je short loc_6a80d2
cmp word ptr [ebp + 022h], 01B0h
jne short loc_6a80d2
fld dword ptr [esp + 074h]
fmul dword ptr ds:[unk_858b48]
fstp dword ptr [esp + 074h]
loc_6a80d2:
fld dword ptr [esp + 074h]
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 041h
jne near ptr loc_6a83ab
test ebp, ebp
je near ptr loc_6a81cc
mov al, byte ptr [ebp + 036h]
and al, 7
cmp al, 2
jne near ptr loc_6a81cc
mov eax, dword ptr [ebp + 0460h]
test eax, eax
je near ptr loc_6a81cc
mov eax, dword ptr [esi + 0460h]
test eax, eax
je near ptr loc_6a81cc
fld dword ptr [esp + 074h]
fcomp dword ptr ds:[unk_858c80]
fnstsw ax
test ah, 041h
jne near ptr loc_6a82aa
lea eax, [esi + 044h]
mov edi, ebp
push eax
lea ecx, [edi + 044h]
push ecx
lea ecx, [esp + 024h]
mov ebx, esi
call near ptr CVector__OperatorMinus
fld dword ptr [esp + 020h]
fmul dword ptr [esi + 0E4h]
fld dword ptr [esp + 024h]
fmul dword ptr [esi + 0E8h]
faddp st(1), st(0)
fld dword ptr [esp + 01Ch]
fmul dword ptr [esi + 0E0h]
faddp st(1), st(0)
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 5
jp short loc_6a8175
mov edi, esi
mov ebx, ebp
loc_6a8175:
push 031h
push ebx
push edi
lea ecx, [esp + 050h]
call near ptr _CEvent_8710D0__constructor
mov edx, dword ptr [edi + 0460h]
mov eax, dword ptr [edx + 047Ch]
push 0
lea ecx, [esp + 048h]
push ecx
lea ecx, [eax + 068h]
mov dword ptr [esp + 074h], 0
call near ptr _ZN11CEventGroup3AddER6CEventb
mov edx, dword ptr [edi + 0460h]
push edx
mov ecx, esi
call near ptr sub_6d5490
lea ecx, [esp + 044h]
mov dword ptr [esp + 06Ch], 0FFFFFFFFh
mov dword ptr [esp + 044h], offset _vmt_CEvent_8710D0
call near ptr CEventVehicleDamage__dtor
loc_6a81cc:
fld dword ptr [esp + 074h]
fcomp dword ptr ds:[unk_858c80]
fnstsw ax
test ah, 041h
jne near ptr loc_6a82aa
mov eax, dword ptr [esi + 0460h]
test eax, eax
mov edi, dword ptr [esi + 0DCh]
je short loc_6a8259
test edi, edi
je short loc_6a8259
mov al, byte ptr [edi + 036h]
and al, 7
cmp al, 2
jne short loc_6a8259
push 0
push -1
call near ptr _Z17FindPlayerVehicleib
add esp, 8
cmp eax, esi
jne short loc_6a8217
cmp byte ptr [edi + 04A4h], 2
je short loc_6a8259
loc_6a8217:
mov eax, dword ptr [edi + 0460h]
test eax, eax
je short loc_6a8259
lea ecx, [esi + 0138h]
call near ptr sub_4f4f00
mov ecx, dword ptr [esi + 0460h]
push 0
push 0
movsx eax, ax
sub eax, 0
push 0
push 03F28F5C3h
push 0
je short loc_6a8252
dec eax
je short loc_6a824e
push 044h
jmp short loc_6a8254
loc_6a824e:
push 042h
jmp short loc_6a8254
loc_6a8252:
push 043h
loc_6a8254:
call near ptr _ZN4CPed3SayEtjfhhh
loc_6a8259:
push 0
push -1
call near ptr _Z17FindPlayerVehicleib
add esp, 8
cmp esi, eax
jne short loc_6a829d
test edi, edi
je short loc_6a829d
mov ecx, esi
call near ptr CVehicle__GetRandomPassenger
test eax, eax
je short loc_6a829d
mov cl, byte ptr [edi + 036h]
push 0
push 0
push 0
and cl, 7
push 03F800000h
cmp cl, 3
push 0
mov ecx, eax
jne short loc_6a8296
push 024h
jmp short loc_6a8298
loc_6a8296:
push 01Dh
loc_6a8298:
call near ptr _ZN4CPed3SayEtjfhhh
loc_6a829d:
push esi
push 011h
mov ecx, offset g_InterestingEvents
call near ptr _ZN18CInterestingEvents3AddENS_5ETypeEP7CEntity
loc_6a82aa:
fld dword ptr [esi + 04C0h]
call near ptr __ftol2
push 0
push -1
mov ebx, eax
call near ptr _Z17FindPlayerVehicleib
add esp, 8
cmp esi, eax
mov al, byte ptr [esi + 0429h]
jne short loc_6a82e5
test al, al
fld dword ptr [esp + 074h]
js short loc_6a82dd
fmul dword ptr ds:[unk_858b8c]
jmp short loc_6a8325
loc_6a82dd:
fmul dword ptr ds:[unk_85f0a0]
jmp short loc_6a8325
loc_6a82e5:
test al, al
js short loc_6a831b
mov edi, dword ptr [esi + 0DCh]
test edi, edi
je short loc_6a830f
push 0
push -1
call near ptr _Z17FindPlayerVehicleib
add esp, 8
cmp edi, eax
jne short loc_6a830f
fld dword ptr [esp + 074h]
fmul dword ptr ds:[unk_862d68]
jmp short loc_6a8325
loc_6a830f:
fld dword ptr [esp + 074h]
fmul dword ptr ds:[unk_858c84]
jmp short loc_6a8325
loc_6a831b:
fld dword ptr [esp + 074h]
fmul dword ptr ds:[unk_85f0fc]
loc_6a8325:
fsubr dword ptr [esi + 04C0h]
fstp dword ptr [esi + 04C0h]
mov al, byte ptr ds:[unk_969164]
test al, al
je short loc_6a8354
mov edi, dword ptr [esi + 0DCh]
test edi, edi
je short loc_6a8354
push 0
push -1
call near ptr _Z17FindPlayerVehicleib
add esp, 8
cmp edi, eax
je short loc_6a8398
loc_6a8354:
fld dword ptr [esi + 04C0h]
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 041h
jp short loc_6a83ab
test bx, bx
jle short loc_6a83ab
mov eax, dword ptr [esi + 0DCh]
test eax, eax
mov dword ptr [esi + 04C0h], 03F800000h
je short loc_6a83ab
cmp word ptr [eax + 022h], 01B0h
jne short loc_6a83ab
push 0
push -1
call near ptr _Z17FindPlayerVehicleib
add esp, 8
cmp eax, esi
je short loc_6a83ab
loc_6a8398:
mov eax, dword ptr [esi + 0DCh]
mov edx, dword ptr [esi]
push 0
mov ecx, esi
push eax
call dword ptr [edx + 0A4h]
loc_6a83ab:
xor edi, edi
mov ebx, 1
loc_6a83b2:
cmp dword ptr [esp + edi*4 + 034h], ebx
je short loc_6a83c8
push edi
lea ecx, [esi + 05A0h]
call near ptr _ZNK14CDamageManager14GetLightStatusE7eLights
cmp eax, ebx
je short loc_6a83d0
loc_6a83c8:
inc edi
cmp edi, 4
jl short loc_6a83b2
jmp short loc_6a83df
loc_6a83d0:
push 0
push 05Ch
lea ecx, [esi + 0138h]
call near ptr _ZN21CAEVehicleAudioEntity13AddAudioEventEif
loc_6a83df:
fld dword ptr [esi + 04C0h]
fcomp dword ptr ds:[unk_859f80]
fnstsw ax
test ah, 5
jp short loc_6a845e
lea edi, [esi + 05A0h]
mov ecx, edi
call near ptr _ZNK14CDamageManager15GetEngineStatusEv
cmp eax, 0E1h
jae near ptr loc_6a84a0
push 0E1h
mov ecx, edi
call near ptr _ZN14CDamageManager15SetEngineStatusEj
mov ecx, dword ptr [esi + 0DCh]
test ecx, ecx
lea eax, [esi + 0928h]
mov dword ptr [esi + 08E4h], 0
mov dword ptr [eax], ecx
je short loc_6a8438
push eax
call near ptr _ZN7CEntity17RegisterReferenceEPPS_
loc_6a8438:
mov ecx, esi
call near ptr CVehicle__GetRandomPassenger
test eax, eax
je short loc_6a84a0
push 0
push 0
push 0
push 03F800000h
push 05DCh
push 021h
mov ecx, eax
call near ptr _ZN4CPed3SayEtjfhhh
jmp short loc_6a84a0
loc_6a845e:
cmp word ptr [esi + 022h], 01A8h
jne short loc_6a84a0
fld dword ptr [esi + 04C0h]
fcomp dword ptr ds:[unk_85a700]
fnstsw ax
test ah, 5
jp short loc_6a8480
push 0C8h
jmp short loc_6a8495
loc_6a8480:
fld dword ptr [esi + 04C0h]
fcomp dword ptr ds:[unk_858edc]
fnstsw ax
test ah, 5
jp short loc_6a84a0
push 064h
loc_6a8495:
lea ecx, [esi + 05A0h]
call near ptr _ZN14CDamageManager15SetEngineStatusEj
loc_6a84a0:
pop edi
pop ebp
pop ebx
loc_6a84a3:
mov ecx, dword ptr [esp + 058h]
pop esi
mov dword ptr fs:[0], ecx
add esp, 060h
ret 018h
db 08Dh,049h,00h ; lea ecx, [ecx]
jpt_6A7BC1:
dd offset loc_6a7db5
dd offset loc_6a7f3b
dd offset loc_6a7c0a
dd offset loc_6a7e71
dd offset loc_6a8000
dd offset loc_6a801f
dd offset loc_6a7f6d
dd offset loc_6a7fa3
dd offset loc_6a7de7
dd offset loc_6a7e19
dd offset loc_6a7e4f
dd offset def_6A7BC1
loc_6a84e8:
db 00h,01h,02h,03h,04h,05h,06h,07h,08h,09h,0Bh,0Bh,0Bh,0Bh,0Bh,0Bh
db 0Bh,0Bh,0Ah,090h,090h,090h,090h,090h
.text ends
end
