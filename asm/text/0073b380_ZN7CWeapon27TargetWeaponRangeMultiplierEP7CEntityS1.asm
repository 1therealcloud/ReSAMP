.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZNK4CPed8IsPlayerEv:near
extern fOne:byte
extern unk_858b3c:byte
extern unk_858ca0:byte
extern unk_b6f081:byte
extern unk_b6f1a8:byte
public _ZN7CWeapon27TargetWeaponRangeMultiplierEP7CEntityS1_
public loc_73b3aa
public loc_73b3c1
public loc_73b3dd
public loc_73b412
public loc_73b418
public loc_73b41f
.text segment byte public use32 'CODE'
_ZN7CWeapon27TargetWeaponRangeMultiplierEP7CEntityS1_:
mov edx, dword ptr [esp + 4]
test edx, edx
je near ptr loc_73b41f
mov ecx, dword ptr [esp + 8]
test ecx, ecx
je near ptr loc_73b41f
mov al, byte ptr [edx + 036h]
and al, 7
cmp al, 2
jne short loc_73b3aa
cmp dword ptr [edx + 0590h], 9
jne short loc_73b418
loc_73b3aa:
cmp al, 3
jne short loc_73b3dd
mov eax, dword ptr [edx + 058Ch]
test eax, eax
je short loc_73b3c1
cmp dword ptr [eax + 0590h], 9
jne short loc_73b418
loc_73b3c1:
mov edx, dword ptr [edx + 0FCh]
test edx, edx
je short loc_73b3dd
mov al, byte ptr [edx + 036h]
and al, 7
cmp al, 2
jne short loc_73b3dd
cmp dword ptr [edx + 0590h], 9
jne short loc_73b418
loc_73b3dd:
mov dl, byte ptr [ecx + 036h]
and dl, 7
cmp dl, 3
jne short loc_73b41f
call near ptr _ZNK4CPed8IsPlayerEv
test al, al
je short loc_73b41f
movzx eax, byte ptr ds:[unk_b6f081]
imul eax, eax, 0238h
mov ax, word ptr [eax + unk_b6f1a8]
db 066h,03Dh,031h,00h ; cmp ax, 0x31
jne short loc_73b412
fld dword ptr ds:[unk_858ca0]
ret
loc_73b412:
db 066h,03Dh,02Dh,00h ; cmp ax, 0x2d
jne short loc_73b41f
loc_73b418:
fld dword ptr ds:[unk_858b3c]
ret
loc_73b41f:
fld dword ptr ds:[fOne]
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
