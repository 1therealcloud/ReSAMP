.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern CWeaponInfo__weaponAimRelated:near
extern _Z30RpAnimBlendClumpGetAssociationP7RpClumpj:near
extern _ZN10FxSystem_c4KillEv:near
extern _ZN11CWeaponInfo13GetWeaponInfoE11eWeaponTypea:near
extern _ZN23CAEPedWeaponAudioEntity13AddAudioEventEi:near
extern _ZN4CPed14GetWeaponSkillE11eWeaponType:near
extern _ZN6CTimer22m_snTimeInMillisecondsE:byte
extern _ZN6CTimer30m_snPreviousTimeInMillisecondsE:byte
extern _ZN6CWorld13PlayerInFocusE:byte
extern _ZN7CWeapon6ReloadEP4CPed:near
extern _ZNK16CPedIntelligence13GetTaskUseGunEv:near
extern _ZNK4CPed8IsPlayerEv:near
extern sub_685700:near
extern sub_73a280:near
extern sub_743d70:near
extern unk_858c20:byte
extern unk_858cdc:byte
extern unk_b7cee5:byte
public _ZN7CWeapon6UpdateEP4CPed
public loc_73db60
public loc_73db65
public loc_73db7f
public loc_73db82
public loc_73db96
public loc_73db9d
public loc_73dbb5
public loc_73dbf9
public loc_73dc3d
public loc_73dc63
public loc_73dc6d
public loc_73dcb8
public loc_73dcf2
public loc_73dd07
public loc_73dd63
public loc_73dd65
public loc_73ddba
public loc_73ddbc
public loc_73dded
public loc_73de09
public loc_73de58
public loc_73de9c
public loc_73deb5
public loc_73dedc
.text segment byte public use32 'CODE'
_ZN7CWeapon6UpdateEP4CPed:
push ebx
push ebp
push esi
push edi
mov edi, dword ptr [esp + 014h]
xor ebx, ebx
cmp edi, ebx
mov esi, ecx
je short loc_73db60
mov eax, dword ptr [esi]
push eax
mov ecx, edi
call near ptr _ZN4CPed14GetWeaponSkillE11eWeaponType
mov ecx, dword ptr [esi]
push eax
push ecx
jmp short loc_73db65
loc_73db60:
mov edx, dword ptr [esi]
push 1
push edx
loc_73db65:
call near ptr _ZN11CWeaponInfo13GetWeaponInfoE11eWeaponTypea
mov ebp, eax
mov eax, dword ptr [esi + 4]
add esp, 8
dec eax
cmp eax, 3
db 077h,0Ah ; ja 0x73db82
db 0FFh,024h,085h ; jmp dword ptr [eax*4 + 0x73dedc]
dd offset loc_73dedc
loc_73db7f:
mov dword ptr [esi + 4], ebx
loc_73db82:
mov ecx, dword ptr [esi + 018h]
cmp ecx, ebx
je short loc_73db96
cmp dword ptr [esi], 012h
je short loc_73db96
call near ptr _ZN10FxSystem_c4KillEv
mov dword ptr [esi + 018h], ebx
loc_73db96:
pop edi
pop esi
pop ebp
pop ebx
ret 4
loc_73db9d:
cmp edi, ebx
je near ptr loc_73dc3d
mov eax, dword ptr [esi]
cmp eax, 01Bh
je short loc_73dbb5
cmp eax, 019h
jne near ptr loc_73dc3d
loc_73dbb5:
mov eax, dword ptr [edi + 046Ch]
shr eax, 01Ah
and eax, 0FFFFFF01h
push eax
mov ecx, ebp
call near ptr sub_73a280
cmp ax, bx
jbe short loc_73dbf9
mov edx, dword ptr [esi + 010h]
movzx ecx, ax
lea eax, [edx + ecx*1]
cmp dword ptr ds:[_ZN6CTimer30m_snPreviousTimeInMillisecondsE], eax
jae short loc_73dbf9
cmp dword ptr ds:[_ZN6CTimer22m_snTimeInMillisecondsE], eax
jb short loc_73dbf9
push 092h
lea ecx, [edi + 0394h]
call near ptr _ZN23CAEPedWeaponAudioEntity13AddAudioEventEi
loc_73dbf9:
mov eax, dword ptr [edi + 046Ch]
shr eax, 01Ah
and eax, 0FFFFFF01h
push eax
mov ecx, ebp
call near ptr CWeaponInfo__weaponAimRelated
cmp ax, bx
jbe short loc_73dc3d
mov edx, dword ptr [esi + 010h]
movzx ecx, ax
lea eax, [edx + ecx*1]
cmp dword ptr ds:[_ZN6CTimer30m_snPreviousTimeInMillisecondsE], eax
jae short loc_73dc3d
cmp dword ptr ds:[_ZN6CTimer22m_snTimeInMillisecondsE], eax
jb short loc_73dc3d
push 093h
lea ecx, [edi + 0394h]
call near ptr _ZN23CAEPedWeaponAudioEntity13AddAudioEventEi
loc_73dc3d:
mov eax, dword ptr ds:[_ZN6CTimer22m_snTimeInMillisecondsE]
cmp eax, dword ptr [esi + 010h]
jbe near ptr loc_73db96
cmp dword ptr [ebp], ebx
je short loc_73dc63
cmp dword ptr [esi + 0Ch], ebx
jne short loc_73dc63
pop edi
mov dword ptr [esi + 4], 3
pop esi
pop ebp
pop ebx
ret 4
loc_73dc63:
pop edi
mov dword ptr [esi + 4], ebx
pop esi
pop ebp
pop ebx
ret 4
loc_73dc6d:
cmp edi, ebx
je near ptr loc_73de9c
cmp dword ptr [esi], 02Fh
jge near ptr loc_73de9c
mov ecx, dword ptr [ebp + 018h]
shr ecx, 0Ch
test cl, 1
mov byte ptr [esp + 014h], 0
je near ptr loc_73de09
movzx edx, byte ptr ds:[_ZN6CWorld13PlayerInFocusE]
imul edx, edx, 0190h
mov al, byte ptr [edx + unk_b7cee5]
test al, al
je short loc_73dcb8
mov ecx, edi
call near ptr _ZNK4CPed8IsPlayerEv
test al, al
jne near ptr loc_73de09
loc_73dcb8:
mov eax, dword ptr [ebp + 018h]
mov ecx, dword ptr [edi + 018h]
shr eax, 0Ch
and al, 1
neg al
sbb eax, eax
and eax, 0E2h
push eax
push ecx
call near ptr _Z30RpAnimBlendClumpGetAssociationP7RpClumpj
mov ebx, eax
add esp, 8
test ebx, ebx
jne short loc_73dcf2
mov ecx, ebp
call near ptr sub_685700
mov edx, dword ptr [edi + 018h]
push eax
push edx
call near ptr _Z30RpAnimBlendClumpGetAssociationP7RpClumpj
add esp, 8
mov ebx, eax
loc_73dcf2:
mov ecx, dword ptr [edi + 047Ch]
call near ptr _ZNK16CPedIntelligence13GetTaskUseGunEv
test eax, eax
mov al, 1
jne short loc_73dd07
mov al, byte ptr [esp + 014h]
loc_73dd07:
test ebx, ebx
je near ptr loc_73dded
mov eax, dword ptr [edi + 046Ch]
shr eax, 01Ah
and eax, 0FFFFFF01h
push eax
mov ecx, ebp
call near ptr sub_73a280
movzx ecx, ax
mov dword ptr [esp + 014h], ecx
fild dword ptr [esp + 014h]
fmul dword ptr ds:[unk_858cdc]
fcom dword ptr [ebx + 020h]
fnstsw ax
test ah, 041h
jp short loc_73dd63
fld dword ptr [ebx + 028h]
fsubr dword ptr [ebx + 020h]
fcomp st(1)
fnstsw ax
fstp st(0)
test ah, 5
jp short loc_73dd65
push 092h
lea ecx, [edi + 0394h]
call near ptr _ZN23CAEPedWeaponAudioEntity13AddAudioEventEi
jmp short loc_73dd65
loc_73dd63:
fstp st(0)
loc_73dd65:
mov edx, dword ptr [edi + 046Ch]
shr edx, 01Ah
and edx, 0FFFFFF01h
push edx
mov ecx, ebp
call near ptr CWeaponInfo__weaponAimRelated
movzx eax, ax
mov dword ptr [esp + 014h], eax
fild dword ptr [esp + 014h]
fmul dword ptr ds:[unk_858cdc]
fcom dword ptr [ebx + 020h]
fnstsw ax
test ah, 041h
jp short loc_73ddba
fld dword ptr [ebx + 028h]
fsubr dword ptr [ebx + 020h]
fcomp st(1)
fnstsw ax
fstp st(0)
test ah, 5
jp short loc_73ddbc
push 093h
lea ecx, [edi + 0394h]
call near ptr _ZN23CAEPedWeaponAudioEntity13AddAudioEventEi
jmp short loc_73ddbc
loc_73ddba:
fstp st(0)
loc_73ddbc:
mov ecx, dword ptr ds:[_ZN6CTimer22m_snTimeInMillisecondsE]
cmp ecx, dword ptr [esi + 010h]
jbe near ptr loc_73de9c
mov edx, dword ptr [ebx + 014h]
fld dword ptr [edx + 010h]
fdivr dword ptr [ebx + 020h]
fcomp dword ptr ds:[unk_858c20]
fnstsw ax
test ah, 5
jp near ptr loc_73de9c
mov dword ptr [esi + 010h], ecx
jmp near ptr loc_73de9c
loc_73dded:
test al, al
je short loc_73de09
mov eax, dword ptr ds:[_ZN6CTimer22m_snTimeInMillisecondsE]
cmp eax, dword ptr [esi + 010h]
jbe near ptr loc_73de9c
mov ecx, eax
mov dword ptr [esi + 010h], ecx
jmp near ptr loc_73de9c
loc_73de09:
mov ecx, ebp
call near ptr sub_743d70
mov edx, dword ptr [edi + 046Ch]
mov ebx, dword ptr [esi + 010h]
shr edx, 01Ah
and edx, 0FFFFFF01h
push edx
mov ecx, ebp
sub ebx, eax
call near ptr sub_73a280
test ax, ax
jbe short loc_73de58
mov ecx, dword ptr ds:[_ZN6CTimer30m_snPreviousTimeInMillisecondsE]
movzx eax, ax
add eax, ebx
cmp ecx, eax
jae short loc_73de58
cmp dword ptr ds:[_ZN6CTimer22m_snTimeInMillisecondsE], eax
jb short loc_73de58
push 092h
lea ecx, [edi + 0394h]
call near ptr _ZN23CAEPedWeaponAudioEntity13AddAudioEventEi
loc_73de58:
mov ecx, dword ptr [edi + 046Ch]
shr ecx, 01Ah
and ecx, 0FFFFFF01h
push ecx
mov ecx, ebp
call near ptr CWeaponInfo__weaponAimRelated
test ax, ax
jbe short loc_73de9c
mov ecx, dword ptr ds:[_ZN6CTimer30m_snPreviousTimeInMillisecondsE]
movzx edx, ax
lea eax, [edx + ebx*1]
cmp ecx, eax
jae short loc_73de9c
cmp dword ptr ds:[_ZN6CTimer22m_snTimeInMillisecondsE], eax
jb short loc_73de9c
push 093h
lea ecx, [edi + 0394h]
call near ptr _ZN23CAEPedWeaponAudioEntity13AddAudioEventEi
loc_73de9c:
mov eax, dword ptr ds:[_ZN6CTimer22m_snTimeInMillisecondsE]
cmp eax, dword ptr [esi + 010h]
jbe short loc_73deb5
push edi
mov ecx, esi
call near ptr _ZN7CWeapon6ReloadEP4CPed
mov dword ptr [esi + 4], 0
loc_73deb5:
mov ecx, dword ptr [esi + 018h]
test ecx, ecx
je near ptr loc_73db96
cmp dword ptr [esi], 012h
je near ptr loc_73db96
call near ptr _ZN10FxSystem_c4KillEv
pop edi
mov dword ptr [esi + 018h], 0
pop esi
pop ebp
pop ebx
ret 4
loc_73dedc:
dd offset loc_73db9d
dd offset loc_73dc6d
dd offset loc_73db82
dd offset loc_73db7f
nop
nop
nop
nop
.text ends
end
