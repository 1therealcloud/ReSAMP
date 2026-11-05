.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern TheCamera:byte
extern _Pi:byte
extern _ZN10CGameLogic17IsCoopGameGoingOnEv:near
extern _ZN10CPlayerPed29GetPlayerInfoForThisPlayerPedEv:near
extern _ZN7CCamera22SetNewPlayerWeaponModeEsss:near
extern _ZNK4CPed8IsPlayerEv:near
extern __ftol2:near
extern _minusPi:byte
extern _twoPi:byte
extern fZero:byte
extern sub_513e40:near
extern unk_858fb8:byte
extern unk_859ab0:byte
extern unk_b6f081:byte
extern unk_b6f19c:byte
extern unk_b6f1a8:byte
extern unk_b6f32c:byte
public _ZN22CTaskSimpleGangDriveBy12PlayerTargetEP4CPed
public loc_621998
public loc_6219e1
public loc_621a06
public loc_621a09
public loc_621a20
public loc_621a33
public loc_621a4c
public loc_621a66
public loc_621a79
public loc_621a8e
public loc_621aa4
public loc_621ab3
public loc_621ab6
public loc_621acf
public loc_621add
public loc_621af6
public loc_621b00
.text segment byte public use32 'CODE'
_ZN22CTaskSimpleGangDriveBy12PlayerTargetEP4CPed:
movzx eax, byte ptr ds:[unk_b6f081]
imul eax, eax, 0238h
mov ax, word ptr [eax + unk_b6f1a8]
sub esp, 0Ch
db 066h,03Dh,037h,00h ; cmp ax, 0x37
push esi
push edi
mov edi, dword ptr [esp + 018h]
mov esi, ecx
je short loc_621998
db 066h,03Dh,031h,00h ; cmp ax, 0x31
je short loc_621998
mov byte ptr [esi + 0Bh], 0
mov byte ptr [esi + 0Ch], 1
db 0E9h,01Eh,01h,00h,00h ; jmp 0x621ab6
loc_621998:
mov al, 1
mov byte ptr [esi + 0Bh], al
mov byte ptr [esi + 0Ch], al
movzx eax, byte ptr ds:[unk_b6f081]
imul eax, eax, 0238h
cmp word ptr [eax + unk_b6f1a8], 031h
lea ecx, [eax + unk_b6f32c]
mov edx, dword ptr [ecx]
mov dword ptr [esp + 8], edx
mov edx, dword ptr [ecx + 4]
mov ecx, dword ptr [ecx + 8]
mov dword ptr [esp + 0Ch], edx
mov dword ptr [esp + 010h], ecx
jne short loc_6219e1
lea edx, [esp + 8]
push edx
lea ecx, [eax + unk_b6f19c]
call near ptr sub_513e40
loc_6219e1:
fld dword ptr [esp + 8]
mov ecx, dword ptr [edi + 058Ch]
fchs
mov eax, dword ptr [ecx + 014h]
test eax, eax
fld dword ptr [esp + 0Ch]
fpatan
je short loc_621a06
fld dword ptr [eax + 010h]
fchs
fld dword ptr [eax + 014h]
fpatan
jmp short loc_621a09
loc_621a06:
fld dword ptr [ecx + 010h]
loc_621a09:
fsubp st(1), st(0)
fcom dword ptr ds:[_Pi]
fnstsw ax
test ah, 041h
jne short loc_621a20
fsub dword ptr ds:[_twoPi]
jmp short loc_621a33
loc_621a20:
fcom dword ptr ds:[_minusPi]
fnstsw ax
test ah, 5
jp short loc_621a33
fadd dword ptr ds:[_twoPi]
loc_621a33:
fadd dword ptr ds:[unk_859ab0]
fcom dword ptr ds:[fZero]
fnstsw ax
test ah, 5
jp short loc_621a4c
fadd dword ptr ds:[_twoPi]
loc_621a4c:
fmul dword ptr ds:[unk_858fb8]
call near ptr __ftol2
movsx eax, al
cmp eax, 3
db 077h,057h ; ja 0x621ab6
db 0FFh,024h,085h ; jmp dword ptr [eax*4 + 0x621b00]
dd offset loc_621b00
loc_621a66:
mov cl, byte ptr [esi + 0Ah]
xor eax, eax
test cl, cl
setne al
lea eax, [eax*4 + 0E9h]
jmp short loc_621ab3
loc_621a79:
mov cl, byte ptr [esi + 0Ah]
neg cl
sbb ecx, ecx
and ecx, 5
add ecx, 0E7h
mov dword ptr [esi + 024h], ecx
jmp short loc_621ab6
loc_621a8e:
mov al, byte ptr [esi + 0Ah]
xor edx, edx
test al, al
setne dl
lea edx, [edx*4 + 0EAh]
mov dword ptr [esi + 024h], edx
jmp short loc_621ab6
loc_621aa4:
mov al, byte ptr [esi + 0Ah]
neg al
sbb eax, eax
and eax, 3
add eax, 0E8h
loc_621ab3:
mov dword ptr [esi + 024h], eax
loc_621ab6:
call near ptr _ZN10CGameLogic17IsCoopGameGoingOnEv
test al, al
jne short loc_621acf
push 0
push 0
push 037h
mov ecx, offset TheCamera
call near ptr _ZN7CCamera22SetNewPlayerWeaponModeEsss
loc_621acf:
mov eax, dword ptr [edi + 0480h]
test eax, eax
je short loc_621add
or dword ptr [eax + 034h], 8
loc_621add:
mov ecx, edi
call near ptr _ZNK4CPed8IsPlayerEv
test al, al
je short loc_621af6
mov ecx, edi
call near ptr _ZN10CPlayerPed29GetPlayerInfoForThisPlayerPedEv
mov byte ptr [eax + 0153h], 0
loc_621af6:
pop edi
pop esi
add esp, 0Ch
ret 4
mov edi, edi
loc_621b00:
dd offset loc_621a66
dd offset loc_621a79
dd offset loc_621a8e
dd offset loc_621aa4
.text ends
end
