.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern CVector__Magnitude:near
extern CVector__Sub:near
extern _Z13FindPlayerPedi:near
extern _ZN10CPlaceable14AllocateMatrixEv:near
extern _ZN11CWeaponInfo13GetWeaponInfoE11eWeaponTypea:near
extern _ZN23CAEPedWeaponAudioEntity13AddAudioEventEi:near
extern _ZN4CPad5ClearEbb:near
extern _ZN4CPad6GetPadEi:near
extern _ZN4CPed10GiveWeaponE11eWeaponTypejb:near
extern _ZN4CPed13GetWeaponSlotE11eWeaponType:near
extern _ZN4CPed14GetWeaponSkillE11eWeaponType:near
extern _ZN4CPed16SetCurrentWeaponE11eWeaponType:near
extern _ZN4CPed3SayEtjfhhh:near
extern _ZN6CStats13IncrementStatEtf:near
extern _ZN6CStats21GetPercentageProgressEv:near
extern _ZN6CTimer22m_snTimeInMillisecondsE:byte
extern _ZN6CWorld12UseDetonatorEP7CEntity:near
extern _ZN6CWorld13PlayerInFocusE:byte
extern _ZN7CWeapon10FireSniperEP4CPedP7CEntityP7CVector:near
extern _ZN7CWeapon14FireAreaEffectEP7CEntityP7CVectorS1_S3_:near
extern _ZN7CWeapon14FireInstantHitEP7CEntityP7CVectorS3_S1_S3_S3_bb:near
extern _ZN7CWeapon14FireProjectileEP7CEntityP7CVectorS1_S3_f:near
extern _ZN7CWeapon14TakePhotographEP7CEntityP7CVector:near
extern _ZN7CWeapon17FireM16_1stPersonEP4CPed:near
extern _ZNK12CTaskManager13GetActiveTaskEv:near
extern _ZNK16CSimpleTransform12UpdateMatrixEP7CMatrix:near
extern _ZNK4CPed8IsPlayerEv:near
extern _ZmlRK7CMatrixRK7CVector:near
extern __ftol2:near
extern _radToDeg:byte
extern fOne:byte
extern sub_743d70:near
extern unk_858628:byte
extern unk_85862c:byte
extern unk_858b1c:byte
extern unk_858cc4:byte
extern unk_858fcc:byte
extern unk_859000:byte
extern unk_862e40:byte
extern unk_86c2fc:byte
extern unk_872c60:byte
extern unk_969178:byte
extern unk_b6f081:byte
extern unk_b6f1a8:byte
extern unk_b6f858:byte
extern unk_b7cee5:byte
public _ZN7CWeapon4FireEP7CEntityP7CVectorS3_S1_S3_S3_
public loc_74236f
public loc_742391
public loc_7423c9
public loc_7423cd
public loc_7423e7
public loc_7423ea
public loc_742412
public loc_74241e
public loc_742429
public loc_742459
public loc_74245c
public loc_74247d
public loc_7424a6
public loc_7424d7
public loc_7424f8
public loc_74251c
public loc_742530
public loc_7425a2
public loc_7425ac
public loc_7425d5
public loc_7425e2
public loc_7425f3
public loc_7425fd
public loc_742600
public loc_742609
public loc_74264f
public loc_742667
public loc_74267f
public loc_742697
public loc_74269a
public loc_7426dd
public loc_7426f6
public loc_742711
public loc_742742
public loc_742757
public loc_74276f
public loc_742787
public loc_742794
public loc_742798
public loc_7427a0
public loc_7427d7
public loc_74281f
public loc_742867
public loc_742887
public loc_742890
public loc_742897
public loc_74289f
public loc_7428b3
public loc_7428cb
public loc_7428cf
public loc_7428e6
public loc_7428e9
public loc_74293e
public loc_7429ab
public loc_7429c7
public loc_7429e9
public loc_7429f2
public loc_7429ff
public loc_742a01
public loc_742a0c
public loc_742a30
public loc_742a4c
public loc_742a58
.text segment byte public use32 'CODE'
_ZN7CWeapon4FireEP7CEntityP7CVectorS3_S1_S3_S3_:
sub esp, 03Ch
push ebx
push esi
push edi
mov esi, ecx
mov eax, dword ptr [esi]
push 1
push eax
mov byte ptr [esp + 017h], 1
mov dword ptr [esp + 020h], 0
mov dword ptr [esp + 024h], 0
mov dword ptr [esp + 028h], 03F19999Ah
call near ptr _ZN11CWeaponInfo13GetWeaponInfoE11eWeaponTypea
mov edi, dword ptr [esp + 054h]
add esp, 8
test edi, edi
mov dword ptr [esp + 014h], eax
mov dword ptr [esp + 010h], 0
je short loc_74236f
mov cl, byte ptr [edi + 036h]
and cl, 7
cmp cl, 3
jne short loc_74236f
mov edx, dword ptr [esi]
push edx
mov ecx, edi
mov dword ptr [esp + 014h], edi
call near ptr _ZN4CPed14GetWeaponSkillE11eWeaponType
push eax
mov eax, dword ptr [esi]
push eax
call near ptr _ZN11CWeaponInfo13GetWeaponInfoE11eWeaponTypea
add esp, 8
mov dword ptr [esp + 014h], eax
loc_74236f:
mov ecx, dword ptr [esp + 050h]
test ecx, ecx
jne short loc_7423c9
mov eax, dword ptr [edi + 014h]
test eax, eax
jne short loc_742391
mov ecx, edi
call near ptr _ZN10CPlaceable14AllocateMatrixEv
mov ecx, dword ptr [edi + 014h]
push ecx
lea ecx, [edi + 4]
call near ptr _ZNK16CSimpleTransform12UpdateMatrixEP7CMatrix
loc_742391:
mov eax, dword ptr [edi + 014h]
lea edx, [esp + 018h]
push edx
push eax
lea eax, [esp + 02Ch]
push eax
call near ptr _ZmlRK7CMatrixRK7CVector
mov ecx, dword ptr [eax]
mov dword ptr [esp + 024h], ecx
mov edx, dword ptr [eax + 4]
mov dword ptr [esp + 028h], edx
mov eax, dword ptr [eax + 8]
lea ecx, [esp + 024h]
add esp, 0Ch
mov dword ptr [esp + 020h], eax
mov dword ptr [esp + 050h], ecx
lea ebx, [esp + 018h]
jmp short loc_7423cd
loc_7423c9:
mov ebx, dword ptr [esp + 054h]
loc_7423cd:
mov al, byte ptr [esi + 014h]
test al, al
je short loc_742412
mov eax, dword ptr [edi + 014h]
test eax, eax
je short loc_7423e7
fld dword ptr [eax + 010h]
fchs
fld dword ptr [eax + 014h]
fpatan
jmp short loc_7423ea
loc_7423e7:
fld dword ptr [edi + 010h]
loc_7423ea:
fmul dword ptr ds:[_radToDeg]
fmul dword ptr ds:[unk_872c60]
fld st(0)
fsin
fmul dword ptr ds:[unk_858fcc]
fsubr dword ptr [ecx]
fstp dword ptr [ecx]
fcos
fmul dword ptr ds:[unk_858fcc]
fadd dword ptr [ecx + 4]
fstp dword ptr [ecx + 4]
loc_742412:
mov eax, dword ptr [esi + 4]
test eax, eax
je short loc_742429
cmp eax, 1
je short loc_742429
loc_74241e:
pop edi
pop esi
xor al, al
pop ebx
add esp, 03Ch
ret 018h
loc_742429:
mov ecx, dword ptr [esi + 8]
test ecx, ecx
jg short loc_74245c
mov ecx, dword ptr [esi + 0Ch]
test ecx, ecx
jle short loc_74241e
cmp eax, 2
je short loc_74241e
mov ecx, dword ptr [esi]
push 1
push ecx
call near ptr _ZN11CWeaponInfo13GetWeaponInfoE11eWeaponTypea
movsx eax, word ptr [eax + 020h]
mov ecx, dword ptr [esi + 0Ch]
add esp, 8
cmp ecx, eax
jae short loc_742459
mov dword ptr [esi + 8], ecx
jmp short loc_74245c
loc_742459:
mov dword ptr [esi + 8], eax
loc_74245c:
mov eax, dword ptr [esi]
add eax, -010h
cmp eax, 01Bh
push ebp
mov ebp, dword ptr [esp + 05Ch]
db 0Fh,087h,025h,03h,00h,00h ; ja 0x742794
db 0Fh,0B6h,090h ; movzx edx, byte ptr [eax + 0x742a30]
dd offset loc_742a30
db 0FFh,024h,095h ; jmp dword ptr [edx*4 + 0x742a0c]
dd offset loc_742a0c
loc_74247d:
mov eax, dword ptr [esp + 064h]
mov ecx, dword ptr [esp + 060h]
mov edx, dword ptr [esp + 054h]
push 1
push 0
push eax
push ecx
push ebp
push ebx
push edx
push edi
mov ecx, esi
call near ptr _ZN7CWeapon14FireInstantHitEP7CEntityP7CVectorS3_S1_S3_S3_bb
mov bl, al
mov byte ptr [esp + 013h], 1
jmp near ptr loc_742798
loc_7424a6:
mov eax, dword ptr [esp + 014h]
test eax, eax
je short loc_7424d7
mov ecx, dword ptr [eax + 0598h]
test ecx, ecx
jne short loc_7424d7
cmp word ptr ds:[unk_b6f858], 7
jne short loc_7424d7
mov eax, dword ptr [esp + 060h]
push eax
push ebp
push edi
mov ecx, esi
call near ptr _ZN7CWeapon10FireSniperEP4CPedP7CEntityP7CVector
mov bl, al
jmp near ptr loc_742798
loc_7424d7:
mov ecx, dword ptr [esp + 060h]
mov edx, dword ptr [esp + 054h]
push 1
push 0
push 0
push ecx
push ebp
push ebx
push edx
push edi
mov ecx, esi
call near ptr _ZN7CWeapon14FireInstantHitEP7CEntityP7CVectorS3_S1_S3_S3_bb
mov bl, al
jmp near ptr loc_742798
loc_7424f8:
mov eax, dword ptr [esp + 014h]
test eax, eax
je short loc_742530
mov ecx, dword ptr [eax + 0598h]
test ecx, ecx
jne short loc_742530
mov ax, word ptr ds:[unk_b6f858]
db 066h,03Dh,022h,00h ; cmp ax, 0x22
je short loc_74251c
db 066h,03Dh,02Dh,00h ; cmp ax, 0x2d
jne short loc_742530
loc_74251c:
push edi
mov ecx, esi
call near ptr _ZN7CWeapon17FireM16_1stPersonEP4CPed
mov bl, al
mov byte ptr [esp + 013h], 1
jmp near ptr loc_742798
loc_742530:
mov eax, dword ptr [esp + 064h]
mov ecx, dword ptr [esp + 060h]
mov edx, dword ptr [esp + 054h]
push 1
push 0
push eax
push ecx
push ebp
push ebx
push edx
push edi
mov ecx, esi
call near ptr _ZN7CWeapon14FireInstantHitEP7CEntityP7CVectorS3_S1_S3_S3_bb
mov bl, al
mov eax, dword ptr [esp + 014h]
test eax, eax
je near ptr loc_742798
mov ecx, dword ptr [eax + 046Ch]
test ch, 1
je short loc_7425a2
mov ecx, eax
mov eax, dword ptr [ecx + 047Ch]
lea ecx, [eax + 4]
call near ptr _ZNK12CTaskManager13GetActiveTaskEv
test eax, eax
je near ptr loc_742798
mov edx, dword ptr [esp + 014h]
mov eax, dword ptr [edx + 047Ch]
lea ecx, [eax + 4]
call near ptr _ZNK12CTaskManager13GetActiveTaskEv
mov edx, dword ptr [eax]
mov ecx, eax
call dword ptr [edx + 010h]
cmp eax, 03FEh
jne near ptr loc_742798
loc_7425a2:
mov byte ptr [esp + 013h], 0
jmp near ptr loc_742798
loc_7425ac:
mov al, byte ptr [edi + 036h]
and al, 7
cmp al, 3
jne near ptr loc_742667
test ebp, ebp
jne short loc_7425d5
mov eax, dword ptr [esp + 060h]
test eax, eax
je near ptr loc_742667
mov eax, dword ptr [edi + 014h]
test eax, eax
je short loc_7425fd
add eax, 030h
jmp short loc_742600
loc_7425d5:
mov eax, dword ptr [edi + 014h]
test eax, eax
lea ecx, [eax + 030h]
jne short loc_7425e2
lea ecx, [edi + 4]
loc_7425e2:
mov eax, dword ptr [ebp + 014h]
test eax, eax
je short loc_7425f3
push ecx
add eax, 030h
lea ecx, [esp + 038h]
jmp short loc_742609
loc_7425f3:
push ecx
lea eax, [ebp + 4]
lea ecx, [esp + 038h]
jmp short loc_742609
loc_7425fd:
lea eax, [edi + 4]
loc_742600:
push eax
mov eax, dword ptr [esp + 064h]
lea ecx, [esp + 044h]
loc_742609:
push eax
push ecx
call near ptr CVector__Sub
mov edx, dword ptr [eax]
mov ecx, dword ptr [eax + 4]
mov dword ptr [esp + 034h], edx
mov edx, dword ptr [eax + 8]
mov dword ptr [esp + 038h], ecx
add esp, 0Ch
lea ecx, [esp + 028h]
mov dword ptr [esp + 030h], edx
call near ptr CVector__Magnitude
fcomp dword ptr ds:[unk_859000]
fnstsw ax
test ah, 041h
je short loc_74264f
mov ecx, edi
call near ptr _ZNK4CPed8IsPlayerEv
test al, al
jne short loc_74264f
xor bl, bl
db 0E9h,0A3h,03h,00h,00h ; jmp 0x7429f2
loc_74264f:
mov eax, dword ptr [esp + 060h]
push 0
push eax
push ebp
push ebx
push edi
mov ecx, esi
call near ptr _ZN7CWeapon14FireProjectileEP7CEntityP7CVectorS1_S3_f
mov bl, al
jmp near ptr loc_742798
loc_742667:
mov ecx, dword ptr [esp + 060h]
push 0
push ecx
push ebp
push ebx
push edi
mov ecx, esi
call near ptr _ZN7CWeapon14FireProjectileEP7CEntityP7CVectorS1_S3_f
mov bl, al
jmp near ptr loc_742798
loc_74267f:
mov eax, dword ptr [esp + 060h]
test eax, eax
je near ptr loc_742711
mov eax, dword ptr [edi + 014h]
test eax, eax
je short loc_742697
add eax, 030h
jmp short loc_74269a
loc_742697:
lea eax, [edi + 4]
loc_74269a:
mov edx, dword ptr [esp + 060h]
push eax
push edx
lea eax, [esp + 030h]
push eax
call near ptr CVector__Sub
add esp, 0Ch
lea ecx, [esp + 028h]
call near ptr CVector__Magnitude
fsub dword ptr ds:[unk_85862c]
fmul dword ptr ds:[unk_858b1c]
fst dword ptr [esp + 054h]
fcomp dword ptr ds:[unk_858cc4]
fnstsw ax
test ah, 5
jp short loc_7426dd
mov dword ptr [esp + 054h], 03E4CCCCDh
jmp short loc_7426f6
loc_7426dd:
fld dword ptr [esp + 054h]
fcomp dword ptr ds:[fOne]
fnstsw ax
test ah, 041h
jne short loc_7426f6
mov dword ptr [esp + 054h], 03F800000h
loc_7426f6:
mov ecx, dword ptr [esp + 054h]
mov edx, dword ptr [esp + 060h]
push ecx
push edx
push ebp
push ebx
push edi
mov ecx, esi
call near ptr _ZN7CWeapon14FireProjectileEP7CEntityP7CVectorS1_S3_f
mov bl, al
jmp near ptr loc_742798
loc_742711:
push -1
call near ptr _Z13FindPlayerPedi
add esp, 4
cmp edi, eax
jne short loc_742742
mov eax, dword ptr [edi + 0480h]
fld dword ptr [eax + 02Ch]
push ecx
fmul dword ptr ds:[unk_862e40]
mov ecx, esi
fstp dword ptr [esp]
push 0
push ebp
push ebx
push edi
call near ptr _ZN7CWeapon14FireProjectileEP7CEntityP7CVectorS1_S3_f
mov bl, al
jmp short loc_742798
loc_742742:
push 03E99999Ah
push 0
push ebp
push ebx
push edi
mov ecx, esi
call near ptr _ZN7CWeapon14FireProjectileEP7CEntityP7CVectorS1_S3_f
mov bl, al
jmp short loc_742798
loc_742757:
mov eax, dword ptr [esp + 060h]
push eax
push ebp
push ebx
push edi
mov ecx, esi
call near ptr _ZN7CWeapon14FireAreaEffectEP7CEntityP7CVectorS1_S3_
mov bl, al
mov byte ptr [esp + 013h], 0
jmp short loc_742798
loc_74276f:
push edi
call near ptr _ZN6CWorld12UseDetonatorEP7CEntity
mov eax, 1
add esp, 4
mov dword ptr [esi + 0Ch], eax
mov dword ptr [esi + 8], eax
mov bl, al
jmp short loc_7427a0
loc_742787:
push ebx
push edi
mov ecx, esi
call near ptr _ZN7CWeapon14TakePhotographEP7CEntityP7CVector
mov bl, al
jmp short loc_742798
loc_742794:
mov bl, byte ptr [esp + 060h]
loc_742798:
test bl, bl
db 0Fh,084h,052h,02h,00h,00h ; je 0x7429f2
loc_7427a0:
mov cl, byte ptr [edi + 036h]
and cl, 7
cmp cl, 3
mov byte ptr [esp + 060h], 0
jne short loc_74281f
cmp dword ptr [esi], 02Bh
je short loc_7427d7
mov edx, dword ptr [edi + 046Ch]
or edx, 010000h
mov ecx, edi
mov dword ptr [edi + 046Ch], edx
call near ptr _ZNK4CPed8IsPlayerEv
test al, al
je short loc_7427d7
mov byte ptr [esp + 060h], 1
loc_7427d7:
push 091h
lea ecx, [edi + 0394h]
call near ptr _ZN23CAEPedWeaponAudioEntity13AddAudioEventEi
mov al, byte ptr [esp + 060h]
test al, al
je short loc_74281f
test ebp, ebp
je short loc_74281f
mov dl, byte ptr [ebp + 036h]
and dl, 7
cmp dl, 3
jne short loc_74281f
cmp dword ptr [esi], 017h
je short loc_74281f
push 0
push 0
push 0
push 03F800000h
push 0C8h
push 0B6h
mov ecx, edi
call near ptr _ZN4CPed3SayEtjfhhh
loc_74281f:
cmp dword ptr [esi], 027h
jne short loc_742867
push 1
push 1
push 028h
mov ecx, edi
call near ptr _ZN4CPed10GiveWeaponE11eWeaponTypejb
push 027h
mov ecx, edi
call near ptr _ZN4CPed13GetWeaponSlotE11eWeaponType
imul eax, eax, 01Ch
cmp dword ptr [eax + edi*1 + 05ACh], 1
jg short loc_742867
push 028h
mov ecx, edi
call near ptr _ZN4CPed13GetWeaponSlotE11eWeaponType
imul eax, eax, 01Ch
push 028h
mov ecx, edi
mov dword ptr [eax + edi*1 + 05A4h], 0
call near ptr _ZN4CPed16SetCurrentWeaponE11eWeaponType
loc_742867:
mov al, byte ptr [esp + 060h]
test al, al
db 074h,030h ; je 0x74289f
mov eax, dword ptr [esi]
add eax, -010h
cmp eax, 018h
db 077h,026h ; ja 0x74289f
db 0Fh,0B6h,080h ; movzx eax, byte ptr [eax + 0x742a58]
dd offset loc_742a58
db 0FFh,024h,085h ; jmp dword ptr [eax*4 + 0x742a4c]
dd offset loc_742a4c
loc_742887:
push 03F800000h
push 07Eh
jmp short loc_742897
loc_742890:
push 03F800000h
push 07Fh
loc_742897:
call near ptr _ZN6CStats13IncrementStatEtf
add esp, 8
loc_74289f:
mov al, byte ptr ds:[unk_969178]
test al, al
jne short loc_7428e9
mov eax, dword ptr [esi + 8]
test eax, eax
jle short loc_7428b3
dec eax
mov dword ptr [esi + 8], eax
loc_7428b3:
mov eax, dword ptr [esi + 0Ch]
test eax, eax
jle short loc_7428e9
cmp eax, 061A8h
mov al, byte ptr [esp + 060h]
jl short loc_7428cb
test al, al
je short loc_7428e9
jmp short loc_7428cf
loc_7428cb:
test al, al
je short loc_7428e6
loc_7428cf:
call near ptr _ZN6CStats21GetPercentageProgressEv
fcomp dword ptr ds:[unk_858628]
fnstsw ax
test ah, 5
jnp short loc_7428e6
cmp dword ptr [esi], 028h
jne short loc_7428e9
loc_7428e6:
dec dword ptr [esi + 0Ch]
loc_7428e9:
mov eax, dword ptr [esi + 8]
test eax, eax
mov dword ptr [esi + 4], 1
jne near ptr loc_7429ab
mov eax, dword ptr [esi + 0Ch]
test eax, eax
jne short loc_74293e
movzx ecx, byte ptr ds:[unk_b6f081]
imul ecx, ecx, 0238h
cmp word ptr [ecx + unk_b6f1a8], 02Eh
jne near ptr loc_7429ff
push 1
push 0
push 0
call near ptr _ZN4CPad6GetPadEi
add esp, 4
mov ecx, eax
call near ptr _ZN4CPad5ClearEbb
pop ebp
pop edi
pop esi
mov al, 1
pop ebx
add esp, 03Ch
ret 018h
loc_74293e:
mov ebp, dword ptr [esp + 018h]
mov dword ptr [esi + 4], 2
mov ebx, dword ptr ds:[_ZN6CTimer22m_snTimeInMillisecondsE]
mov ecx, ebp
call near ptr sub_743d70
add eax, ebx
push -1
mov dword ptr [esi + 010h], eax
call near ptr _Z13FindPlayerPedi
add esp, 4
cmp edi, eax
jne near ptr loc_7429ff
movzx edx, byte ptr ds:[_ZN6CWorld13PlayerInFocusE]
imul edx, edx, 0190h
mov al, byte ptr [edx + unk_b7cee5]
test al, al
je short loc_7429ff
mov edi, dword ptr ds:[_ZN6CTimer22m_snTimeInMillisecondsE]
mov ecx, ebp
call near ptr sub_743d70
cdq
and edx, 3
add eax, edx
sar eax, 2
pop ebp
add eax, edi
pop edi
mov dword ptr [esi + 010h], eax
pop esi
mov al, 1
pop ebx
add esp, 03Ch
ret 018h
loc_7429ab:
mov al, byte ptr [esp + 013h]
test al, al
je short loc_7429e9
cmp dword ptr [esi], 02Bh
jne short loc_7429c7
mov eax, dword ptr ds:[_ZN6CTimer22m_snTimeInMillisecondsE]
add eax, 044Ch
mov dword ptr [esi + 010h], eax
jmp short loc_7429f2
loc_7429c7:
mov eax, dword ptr [esp + 018h]
fld dword ptr [eax + 044h]
fsub dword ptr [eax + 040h]
fmul dword ptr ds:[unk_86c2fc]
call near ptr __ftol2
mov ecx, dword ptr ds:[_ZN6CTimer22m_snTimeInMillisecondsE]
sub ecx, eax
mov dword ptr [esi + 010h], ecx
jmp short loc_7429f2
loc_7429e9:
mov edx, dword ptr ds:[_ZN6CTimer22m_snTimeInMillisecondsE]
mov dword ptr [esi + 010h], edx
loc_7429f2:
mov esi, dword ptr [esi]
test esi, esi
je short loc_7429ff
cmp esi, 5
mov al, bl
jne short loc_742a01
loc_7429ff:
mov al, 1
loc_742a01:
pop ebp
pop edi
pop esi
pop ebx
add esp, 03Ch
ret 018h
nop
loc_742a0c:
dd offset loc_74267f
dd offset loc_7424f8
dd offset loc_74247d
dd offset loc_7424a6
dd offset loc_7425ac
dd offset loc_742757
dd offset loc_74276f
dd offset loc_742787
dd offset loc_742794
loc_742a30:
db 00h,00h,00h,08h,08h,08h,01h,01h,01h,02h,02h,02h,01h,01h,01h,01h
db 01h,01h,03h,04h,04h,05h,01h,00h,06h,05h,05h,07h
loc_742a4c:
dd offset loc_742890
dd offset loc_742887
dd offset loc_74289f
loc_742a58:
db 00h,02h,00h,00h,02h,02h,01h,01h,01h,01h,01h,01h,01h,01h,01h,01h
db 01h,01h,01h,00h,00h,02h,01h,00h,00h,090h,090h,090h,090h,090h,090h,090h
db 090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
