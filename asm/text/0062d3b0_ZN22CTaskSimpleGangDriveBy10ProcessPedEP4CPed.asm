.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN10CPlayerPed16GetPadFromPlayerEv:near
extern _ZN11CWeaponInfo13GetWeaponInfoE11eWeaponTypea:near
extern _ZN21CAnimBlendAssociation14SetCurrentTimeEf:near
extern _ZN22CTaskSimpleGangDriveBy10ManageAnimEP4CPed:near
extern _ZN22CTaskSimpleGangDriveBy12PlayerTargetEP4CPed:near
extern _ZN22CTaskSimpleGangDriveBy13LookForTargetEP4CPed:near
extern _ZN22CTaskSimpleGangDriveBy15ANIM_LOOP_STARTE:byte
extern _ZN22CTaskSimpleGangDriveBy6AimGunEP4CPed:near
extern _ZN22CTaskSimpleGangDriveBy7FireGunEP4CPed:near
extern _ZN4CPad9GetWeaponEP10CPlayerPed:near
extern _ZN4CPed14AddWeaponModelEi:near
extern _ZN4CPed14GetWeaponSkillEv:near
extern _ZN4CPed3SayEtjfhhh:near
extern _ZN6CTimer12ms_fTimeStepE:byte
extern _ZN6CTimer22m_snTimeInMillisecondsE:byte
extern _ZN7CWeapon6UpdateEP4CPed:near
extern _ZN8CVehicle17SetWindowOpenFlagEh:near
extern _ZNK4CPed8IsPlayerEv:near
extern _ZNK8CVehicle13CanPedLeanOutEP4CPed:near
extern __ftol2:near
extern fOne:byte
extern fZero:byte
extern random:near
extern unk_858b38:byte
extern unk_858b8c:byte
extern unk_858c4c:byte
extern unk_858c58:byte
extern unk_8d2e80:byte
extern unk_8d2e84:byte
public _ZN22CTaskSimpleGangDriveBy10ProcessPedEP4CPed
public loc_62d3e8
public loc_62d400
public loc_62d42c
public loc_62d458
public loc_62d4a1
public loc_62d4d5
public loc_62d4f7
public loc_62d504
public loc_62d517
public loc_62d52a
public loc_62d536
public loc_62d53a
public loc_62d54a
public loc_62d551
public loc_62d58d
public loc_62d5a2
public loc_62d5a7
public loc_62d5c1
public loc_62d60a
public loc_62d612
public loc_62d634
public loc_62d656
public loc_62d68e
public loc_62d6a8
public loc_62d6bb
public loc_62d703
public loc_62d764
public loc_62d77b
public loc_62d7a0
public loc_62d7ae
public loc_62d7b4
public loc_62d7d8
public loc_62d810
public loc_62d818
public loc_62d843
public loc_62d860
public loc_62d892
public loc_62d8a9
public loc_62d8b7
public loc_62d8c3
public loc_62d8e9
public loc_62d8ef
public loc_62d8f6
public loc_62d8fa
public loc_62d913
public loc_62d917
public loc_62d939
public loc_62d980
public loc_62d9a3
public loc_62d9ab
public loc_62d9b7
public loc_62d9c0
.text segment byte public use32 'CODE'
_ZN22CTaskSimpleGangDriveBy10ProcessPedEP4CPed:
push ebp
mov ebp, dword ptr [esp + 8]
movsx eax, byte ptr [ebp + 0718h]
imul eax, eax, 01Ch
push esi
mov esi, ecx
push edi
mov edi, dword ptr [eax + ebp*1 + 05A0h]
mov ecx, ebp
call near ptr _ZN4CPed14GetWeaponSkillEv
push eax
push edi
call near ptr _ZN11CWeaponInfo13GetWeaponInfoE11eWeaponTypea
add esp, 8
test eax, eax
je short loc_62d3e8
cmp dword ptr [eax], 1
db 0Fh,085h,0CFh,05h,00h,00h ; jne 0x62d9b7
loc_62d3e8:
mov ecx, dword ptr [ebp + 058Ch]
test ecx, ecx
je short loc_62d400
push ebp
call near ptr _ZNK8CVehicle13CanPedLeanOutEP4CPed
test al, al
db 0Fh,084h,0B7h,05h,00h,00h ; je 0x62d9b7
loc_62d400:
mov al, byte ptr [esi + 8]
test al, al
db 0Fh,085h,0ACh,05h,00h,00h ; jne 0x62d9b7
mov eax, dword ptr [esi + 018h]
test eax, eax
jne short loc_62d42c
mov edi, dword ptr ds:[_ZN6CTimer22m_snTimeInMillisecondsE]
push 03E8h
push 0
call near ptr random
add esp, 8
add eax, edi
mov dword ptr [esi + 018h], eax
loc_62d42c:
mov eax, dword ptr [esi + 030h]
test eax, eax
jne short loc_62d458
movsx ecx, byte ptr [ebp + 0718h]
imul ecx, ecx, 01Ch
mov edi, dword ptr [ecx + ebp*1 + 05A0h]
mov ecx, ebp
call near ptr _ZN4CPed14GetWeaponSkillEv
push eax
push edi
call near ptr _ZN11CWeaponInfo13GetWeaponInfoE11eWeaponTypea
add esp, 8
mov dword ptr [esi + 030h], eax
loc_62d458:
mov eax, dword ptr [ebp + 046Ch]
test ah, 1
db 0Fh,084h,044h,05h,00h,00h ; je 0x62d9ab
mov eax, dword ptr [ebp + 058Ch]
test eax, eax
db 0Fh,084h,036h,05h,00h,00h ; je 0x62d9ab
fld dword ptr [ebp + 0540h]
fcomp dword ptr ds:[fOne]
fnstsw ax
test ah, 5
db 0Fh,08Bh,01Fh,05h,00h,00h ; jnp 0x62d9ab
mov ecx, ebp
call near ptr _ZNK4CPed8IsPlayerEv
test al, al
jne short loc_62d4a1
or dword ptr [ebp + 0478h], 0100000h
loc_62d4a1:
mov eax, dword ptr [esi + 028h]
test eax, eax
push ebx
mov ebx, 9
mov edi, 04Ah
jne near ptr loc_62d58d
mov eax, dword ptr [ebp + 058Ch]
mov ecx, dword ptr [eax + 0594h]
cmp ecx, 2
jne short loc_62d4d5
mov dword ptr [esi + 028h], 04Bh
mov byte ptr [esi + 0Ah], 0
jmp short loc_62d551
loc_62d4d5:
cmp dword ptr [eax + 0590h], ebx
jne short loc_62d504
cmp dword ptr [eax + 0640h], 2
jne short loc_62d4f7
cmp dword ptr [eax + 0460h], ebp
jne short loc_62d4f7
mov dword ptr [esi + 028h], edi
mov byte ptr [esi + 0Ah], 0
jmp short loc_62d551
loc_62d4f7:
mov dword ptr [esi + 028h], 049h
mov byte ptr [esi + 0Ah], 0
jmp short loc_62d551
loc_62d504:
test ecx, ecx
jne short loc_62d54a
cmp ebp, dword ptr [eax + 0464h]
jne short loc_62d517
mov byte ptr [esp + 014h], 8
jmp short loc_62d536
loc_62d517:
cmp ebp, dword ptr [eax + 0468h]
jne short loc_62d52a
mov byte ptr [esp + 014h], 0Bh
mov byte ptr [esi + 0Ah], 0
jmp short loc_62d53a
loc_62d52a:
cmp ebp, dword ptr [eax + 046Ch]
jne short loc_62d54a
mov byte ptr [esp + 014h], bl
loc_62d536:
mov byte ptr [esi + 0Ah], 1
loc_62d53a:
mov edx, dword ptr [esp + 014h]
mov ecx, dword ptr [ebp + 058Ch]
push edx
call near ptr _ZN8CVehicle17SetWindowOpenFlagEh
loc_62d54a:
mov dword ptr [esi + 028h], 048h
loc_62d551:
mov ecx, ebp
call near ptr _ZNK4CPed8IsPlayerEv
test al, al
jne short loc_62d58d
mov eax, dword ptr [ebp + 04F4h]
test eax, eax
jne short loc_62d58d
movsx eax, byte ptr [ebp + 0718h]
imul eax, eax, 01Ch
mov eax, dword ptr [eax + ebp*1 + 05A0h]
push 1
push eax
call near ptr _ZN11CWeaponInfo13GetWeaponInfoE11eWeaponTypea
mov ecx, dword ptr [eax + 0Ch]
add esp, 8
push ecx
mov ecx, ebp
call near ptr _ZN4CPed14AddWeaponModelEi
loc_62d58d:
mov ecx, ebp
call near ptr _ZNK4CPed8IsPlayerEv
test al, al
mov ecx, esi
push ebp
je short loc_62d5a2
call near ptr _ZN22CTaskSimpleGangDriveBy12PlayerTargetEP4CPed
jmp short loc_62d5a7
loc_62d5a2:
call near ptr _ZN22CTaskSimpleGangDriveBy13LookForTargetEP4CPed
loc_62d5a7:
cmp dword ptr [esi + 028h], edi
jne short loc_62d5c1
mov eax, dword ptr [ebp + 058Ch]
cmp dword ptr [eax + 0590h], ebx
jne short loc_62d5c1
mov byte ptr [eax + 07B4h], 1
loc_62d5c1:
push ebp
mov ecx, esi
call near ptr _ZN22CTaskSimpleGangDriveBy10ManageAnimEP4CPed
test al, al
mov bl, 3
je near ptr loc_62d7d8
mov ecx, dword ptr [esi + 02Ch]
test byte ptr [ecx + 02Eh], 1
je short loc_62d612
fld dword ptr [ecx + 020h]
fcomp dword ptr ds:[unk_8d2e84]
fnstsw ax
test ah, 041h
jne short loc_62d612
fld dword ptr [ecx + 028h]
fsubr dword ptr [ecx + 020h]
fcomp dword ptr ds:[unk_8d2e84]
fnstsw ax
test ah, 041h
jp short loc_62d612
mov al, byte ptr [esi + 010h]
cmp al, 2
je short loc_62d60a
db 03Ah,0C3h ; cmp al, bl
jne short loc_62d612
loc_62d60a:
push ebp
mov ecx, esi
call near ptr _ZN22CTaskSimpleGangDriveBy7FireGunEP4CPed
loc_62d612:
mov ecx, dword ptr [esi + 02Ch]
mov dl, byte ptr [ecx + 02Eh]
and dl, 1
mov edi, 0FFFEh
jne short loc_62d68e
cmp word ptr [esi + 016h], 0
jg short loc_62d68e
mov al, byte ptr [esi + 0Fh]
cmp al, 2
je short loc_62d634
db 03Ah,0C3h ; cmp al, bl
jne short loc_62d68e
loc_62d634:
fld dword ptr [ecx + 020h]
mov eax, dword ptr [ecx + 014h]
fld dword ptr [eax + 010h]
fcompp
fnstsw ax
test ah, 041h
je short loc_62d656
fld dword ptr [ecx + 01Ch]
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 1
jne short loc_62d68e
loc_62d656:
or byte ptr [ecx + 02Eh], 1
mov ecx, dword ptr [esi + 030h]
movsx edx, word ptr [ecx + 020h]
mov dword ptr [esp + 014h], edx
fild dword ptr [esp + 014h]
fmul dword ptr ds:[unk_858b8c]
call near ptr __ftol2
push eax
push 1
call near ptr random
mov byte ptr [esi + 011h], al
mov al, byte ptr [esi + 0Fh]
add esp, 8
mov byte ptr [esi + 010h], al
mov byte ptr [esi + 0Fh], 0
jmp short loc_62d703
loc_62d68e:
test dl, dl
jne short loc_62d6bb
cmp byte ptr [esi + 0Fh], 7
jne short loc_62d6a8
or byte ptr [ecx + 02Eh], 1
mov cl, byte ptr [esi + 0Fh]
mov byte ptr [esi + 010h], cl
mov byte ptr [esi + 0Fh], 7
jmp short loc_62d703
loc_62d6a8:
test dl, dl
jne short loc_62d6bb
movsx eax, word ptr [ecx + 02Ch]
cmp eax, dword ptr [esi + 024h]
je short loc_62d6bb
or byte ptr [ecx + 02Eh], 1
jmp short loc_62d703
loc_62d6bb:
cmp byte ptr [esi + 010h], 1
jne short loc_62d703
test dl, dl
je short loc_62d703
movsx edx, word ptr [ecx + 02Ch]
cmp edx, dword ptr [esi + 024h]
jne short loc_62d703
fld dword ptr [ecx + 020h]
fcomp dword ptr ds:[_ZN22CTaskSimpleGangDriveBy15ANIM_LOOP_STARTE]
fnstsw ax
test ah, 041h
jne short loc_62d703
fld dword ptr [ecx + 028h]
fsubr dword ptr [ecx + 020h]
fcomp dword ptr ds:[_ZN22CTaskSimpleGangDriveBy15ANIM_LOOP_STARTE]
fnstsw ax
test ah, 041h
jp short loc_62d703
and word ptr [ecx + 02Eh], di
mov eax, dword ptr ds:[_ZN22CTaskSimpleGangDriveBy15ANIM_LOOP_STARTE]
mov ecx, dword ptr [esi + 02Ch]
push eax
call near ptr _ZN21CAnimBlendAssociation14SetCurrentTimeEf
loc_62d703:
mov ecx, dword ptr [esi + 02Ch]
movsx edx, word ptr [ecx + 02Ch]
cmp edx, dword ptr [esi + 024h]
jne near ptr loc_62d7d8
fld dword ptr [ecx + 020h]
fcomp dword ptr ds:[unk_8d2e80]
fnstsw ax
test ah, 041h
jne near ptr loc_62d7d8
fld dword ptr [ecx + 028h]
fsubr dword ptr [ecx + 020h]
fcomp dword ptr ds:[unk_8d2e80]
fnstsw ax
test ah, 041h
jp near ptr loc_62d7d8
movsx eax, byte ptr [ebp + 0718h]
imul eax, eax, 01Ch
cmp dword ptr [eax + ebp*1 + 05A4h], 2
jne short loc_62d764
cmp byte ptr [esi + 0Fh], 2
jg short loc_62d764
mov byte ptr [esi + 0Fh], 2
mov word ptr [esi + 016h], 07D0h
jmp short loc_62d7d8
loc_62d764:
mov al, byte ptr [esi + 0Fh]
cmp al, 2
je short loc_62d77b
db 03Ah,0C3h ; cmp al, bl
je short loc_62d77b
cmp byte ptr [esi + 010h], bl
jne short loc_62d7b4
mov dl, byte ptr [esi + 011h]
test dl, dl
jle short loc_62d7b4
loc_62d77b:
mov dl, byte ptr [esi + 0Bh]
test dl, dl
je short loc_62d7b4
mov edx, dword ptr ds:[_ZN22CTaskSimpleGangDriveBy15ANIM_LOOP_STARTE]
push edx
call near ptr _ZN21CAnimBlendAssociation14SetCurrentTimeEf
mov eax, dword ptr [esi + 02Ch]
or byte ptr [eax + 02Eh], 1
mov al, byte ptr [esi + 0Fh]
cmp al, byte ptr [esi + 010h]
jle short loc_62d7a0
mov byte ptr [esi + 010h], al
loc_62d7a0:
cmp byte ptr [esi + 010h], bl
mov byte ptr [esi + 0Fh], 0
jne short loc_62d7ae
dec byte ptr [esi + 011h]
jmp short loc_62d7d8
loc_62d7ae:
mov byte ptr [esi + 011h], 0
jmp short loc_62d7d8
loc_62d7b4:
cmp al, 1
jne short loc_62d7d8
mov eax, dword ptr ds:[_ZN22CTaskSimpleGangDriveBy15ANIM_LOOP_STARTE]
push eax
call near ptr _ZN21CAnimBlendAssociation14SetCurrentTimeEf
mov eax, dword ptr [esi + 02Ch]
and word ptr [eax + 02Eh], di
mov byte ptr [esi + 010h], 1
mov byte ptr [esi + 0Fh], 0
mov word ptr [esi + 016h], 0FFFFh
loc_62d7d8:
mov al, byte ptr [esi + 010h]
test al, al
je short loc_62d818
cmp al, 4
jge short loc_62d818
mov ecx, dword ptr [esi + 02Ch]
test ecx, ecx
je short loc_62d818
fld dword ptr [ecx + 018h]
fcomp dword ptr ds:[unk_858b8c]
fnstsw ax
test ah, 041h
je short loc_62d810
fld dword ptr [ecx + 01Ch]
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 041h
jne short loc_62d818
test byte ptr [ecx + 02Eh], 1
jne short loc_62d818
loc_62d810:
push ebp
mov ecx, esi
call near ptr _ZN22CTaskSimpleGangDriveBy6AimGunEP4CPed
loc_62d818:
mov di, word ptr [esi + 016h]
test di, di
jge short loc_62d843
movsx ecx, byte ptr [esi + 013h]
mov edx, 064h
sub edx, ecx
imul edx, edx, 064h
push edx
push 0C8h
call near ptr random
add esp, 8
mov word ptr [esi + 016h], ax
jmp short loc_62d860
loc_62d843:
fld dword ptr ds:[_ZN6CTimer12ms_fTimeStepE]
fmul dword ptr ds:[unk_858b38]
fmul dword ptr ds:[unk_858c4c]
call near ptr __ftol2
sub edi, eax
mov word ptr [esi + 016h], di
loc_62d860:
mov ecx, ebp
call near ptr _ZNK4CPed8IsPlayerEv
test al, al
je short loc_62d892
cmp byte ptr [esi + 0Fh], 4
jge short loc_62d892
mov ecx, ebp
mov word ptr [esi + 016h], 0
call near ptr _ZN10CPlayerPed16GetPadFromPlayerEv
push ebp
mov ecx, eax
call near ptr _ZN4CPad9GetWeaponEP10CPlayerPed
test eax, eax
setne al
inc al
mov byte ptr [esi + 0Fh], al
db 0EBh,068h ; jmp 0x62d8fa
loc_62d892:
mov al, byte ptr [esi + 0Fh]
test al, al
db 075h,061h ; jne 0x62d8fa
movsx eax, byte ptr [esi + 010h]
cmp eax, 7
db 077h,04Dh ; ja 0x62d8ef
db 0FFh,024h,085h ; jmp dword ptr [eax*4 + 0x62d9c0]
dd offset loc_62d9c0
loc_62d8a9:
mov al, byte ptr [esi + 013h]
test al, al
jne short loc_62d8b7
mov al, byte ptr [esi + 0Ch]
test al, al
jne short loc_62d8f6
loc_62d8b7:
mov al, byte ptr [esi + 0Bh]
test al, al
je short loc_62d8c3
mov byte ptr [esi + 0Fh], bl
jmp short loc_62d8fa
loc_62d8c3:
cmp word ptr [esi + 016h], 0
jg short loc_62d8fa
fld dword ptr ds:[_ZN6CTimer12ms_fTimeStepE]
fmul dword ptr ds:[unk_858b38]
fmul dword ptr ds:[unk_858c4c]
call near ptr __ftol2
shl eax, 1
mov word ptr [esi + 016h], ax
jmp short loc_62d8fa
loc_62d8e9:
mov byte ptr [esi + 0Fh], 7
jmp short loc_62d8fa
loc_62d8ef:
mov al, byte ptr [esi + 0Ch]
test al, al
je short loc_62d8fa
loc_62d8f6:
mov byte ptr [esi + 0Fh], 1
loc_62d8fa:
mov al, byte ptr [esi + 010h]
cmp al, 4
pop ebx
je short loc_62d917
mov ecx, dword ptr [esi + 02Ch]
test ecx, ecx
jne short loc_62d917
cmp al, 7
je short loc_62d913
cmp byte ptr [esi + 0Fh], 7
jne short loc_62d917
loc_62d913:
mov byte ptr [esi + 8], 1
loc_62d917:
mov ecx, ebp
call near ptr _ZNK4CPed8IsPlayerEv
test al, al
je short loc_62d939
movsx ecx, byte ptr [ebp + 0718h]
imul ecx, ecx, 01Ch
push ebp
lea ecx, [ecx + ebp*1 + 05A0h]
call near ptr _ZN7CWeapon6UpdateEP4CPed
loc_62d939:
mov eax, dword ptr [ebp + 058Ch]
fld dword ptr [eax + 048h]
fld dword ptr [eax + 044h]
fld st(0)
fmul st(0), st(1)
fld st(2)
fmul st(0), st(3)
faddp st(1), st(0)
fstp st(2)
fstp st(0)
fcom dword ptr ds:[unk_858b8c]
fnstsw ax
test ah, 041h
jne short loc_62d980
push 0
fstp st(0)
push 0
push 0
push 03F800000h
push 0
push 01Fh
mov ecx, ebp
call near ptr _ZN4CPed3SayEtjfhhh
pop edi
pop esi
xor al, al
pop ebp
ret 4
loc_62d980:
fcomp dword ptr ds:[unk_858c58]
fnstsw ax
test ah, 5
jp short loc_62d9a3
push 0
push 0
push 0
push 03F800000h
push 0
push 01Eh
mov ecx, ebp
call near ptr _ZN4CPed3SayEtjfhhh
loc_62d9a3:
pop edi
pop esi
xor al, al
pop ebp
ret 4
loc_62d9ab:
mov edx, dword ptr [esi]
push 0
push 1
push ebp
mov ecx, esi
call dword ptr [edx + 018h]
loc_62d9b7:
pop edi
pop esi
mov al, 1
pop ebp
ret 4
nop
loc_62d9c0:
dd offset loc_62d8ef
dd offset loc_62d8a9
dd offset loc_62d8ef
dd offset loc_62d8ef
dd offset loc_62d8ef
dd offset loc_62d8ef
dd offset loc_62d8e9
dd offset loc_62d8e9
.text ends
end
