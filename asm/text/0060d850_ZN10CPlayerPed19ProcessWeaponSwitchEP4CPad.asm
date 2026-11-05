.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN10CGameLogic17IsCoopGameGoingOnEv:near
extern _ZN10CPlayerPed23MakeChangesForNewWeaponE11eWeaponType:near
extern _ZN11CWeaponInfo13GetWeaponInfoE11eWeaponTypea:near
extern _ZN4CPad23CycleWeaponLeftJustDownEv:near
extern _ZN4CPad24CycleWeaponRightJustDownEv:near
extern _ZN4CPad9GetWeaponEP10CPlayerPed:near
extern _ZN4CPed17RemoveWeaponAnimsEif:near
extern _ZN7CDarkel13FrenzyOnGoingEv:near
extern _ZN7CWeapon19CanBeUsedFor2PlayerEv:near
extern _ZN7CWeapon21HasWeaponAmmoToBeUsedEv:near
extern _ZNK16CPedIntelligence13GetTaskUseGunEv:near
extern _ZNK16CPedIntelligence14GetTaskJetPackEv:near
extern unk_b6f858:byte
public _ZN10CPlayerPed19ProcessWeaponSwitchEP4CPad
public loc_60d950
public loc_60d99e
public loc_60d9b4
public loc_60d9be
public loc_60da08
public loc_60da7c
public loc_60dad4
public loc_60dae5
public loc_60db4c
public loc_60db5a
public loc_60db65
public loc_60db80
public loc_60db8c
public loc_60dba9
public loc_60dbb8
public loc_60dbbb
public loc_60dbbc
public loc_60dc0a
public loc_60dc3f
.text segment byte public use32 'CODE'
_ZN10CPlayerPed19ProcessWeaponSwitchEP4CPad:
push esi
push edi
mov esi, ecx
call near ptr _ZN7CDarkel13FrenzyOnGoingEv
test al, al
jne near ptr loc_60dbbc
mov eax, dword ptr [esi + 0FCh]
test eax, eax
jne near ptr loc_60dbbc
mov ecx, dword ptr [esi + 047Ch]
call near ptr _ZNK16CPedIntelligence14GetTaskJetPackEv
test eax, eax
jne near ptr loc_60dbbc
mov eax, dword ptr [esi + 071Ch]
test eax, eax
mov edi, dword ptr [esp + 0Ch]
jne near ptr loc_60d9be
mov eax, dword ptr [esi + 0480h]
mov ecx, dword ptr [eax + 034h]
test cl, 8
jne near ptr loc_60d9be
mov dl, byte ptr [eax + 085h]
test dl, dl
jne near ptr loc_60d9be
test ch, 8
jne near ptr loc_60d9be
mov ecx, edi
call near ptr _ZN4CPad24CycleWeaponRightJustDownEv
test al, al
je near ptr loc_60da7c
mov ax, word ptr ds:[unk_b6f858]
db 066h,03Dh,022h,00h ; cmp ax, 0x22
je near ptr loc_60d9be
db 066h,03Dh,02Ah,00h ; cmp ax, 0x2a
je near ptr loc_60d9be
db 066h,03Dh,07h,00h ; cmp ax, 7
je near ptr loc_60d9be
db 066h,03Dh,027h,00h ; cmp ax, 0x27
je near ptr loc_60d9be
db 066h,03Dh,08h,00h ; cmp ax, 8
je near ptr loc_60d9be
db 066h,03Dh,028h,00h ; cmp ax, 0x28
je near ptr loc_60d9be
db 066h,03Dh,033h,00h ; cmp ax, 0x33
je near ptr loc_60d9be
db 066h,03Dh,034h,00h ; cmp ax, 0x34
je near ptr loc_60d9be
db 066h,03Dh,02Eh,00h ; cmp ax, 0x2e
je near ptr loc_60d9be
mov al, byte ptr [esi + 0718h]
mov ecx, dword ptr [esi + 0480h]
inc al
mov byte ptr [ecx + 020h], al
mov ecx, dword ptr [esi + 0480h]
mov al, byte ptr [ecx + 020h]
cmp al, 0Dh
jge short loc_60d9b4
db 08Dh,09Bh,00h,00h,00h,00h ; lea ebx, [ebx]
loc_60d950:
movsx edx, al
imul edx, edx, 01Ch
mov eax, dword ptr [edx + esi*1 + 05A0h]
test eax, eax
je short loc_60d99e
movsx eax, byte ptr [ecx + 020h]
imul eax, eax, 01Ch
lea ecx, [eax + esi*1 + 05A0h]
call near ptr _ZN7CWeapon21HasWeaponAmmoToBeUsedEv
test al, al
je short loc_60d99e
call near ptr _ZN10CGameLogic17IsCoopGameGoingOnEv
test al, al
je short loc_60d9be
mov eax, dword ptr [esi + 0480h]
movsx ecx, byte ptr [eax + 020h]
imul ecx, ecx, 01Ch
lea ecx, [ecx + esi*1 + 05A0h]
call near ptr _ZN7CWeapon19CanBeUsedFor2PlayerEv
test al, al
jne short loc_60d9be
loc_60d99e:
mov eax, dword ptr [esi + 0480h]
inc byte ptr [eax + 020h]
mov ecx, dword ptr [esi + 0480h]
mov al, byte ptr [ecx + 020h]
cmp al, 0Dh
jl short loc_60d950
loc_60d9b4:
mov edx, dword ptr [esi + 0480h]
mov byte ptr [edx + 020h], 0
loc_60d9be:
movsx edx, byte ptr [esi + 0718h]
imul edx, edx, 01Ch
mov eax, dword ptr [edx + esi*1 + 05A0h]
push 1
push eax
call near ptr _ZN11CWeaponInfo13GetWeaponInfoE11eWeaponTypea
mov ecx, dword ptr [eax]
add esp, 8
test ecx, ecx
je near ptr loc_60dbbc
push esi
mov ecx, edi
call near ptr _ZN4CPad9GetWeaponEP10CPlayerPed
test eax, eax
je short loc_60da08
movsx eax, byte ptr [esi + 0718h]
imul eax, eax, 01Ch
cmp dword ptr [eax + esi*1 + 05A0h], 026h
je near ptr loc_60dbbc
loc_60da08:
mov cl, byte ptr [esi + 0718h]
movsx edx, cl
imul edx, edx, 01Ch
mov eax, dword ptr [edx + esi*1 + 05ACh]
add edx, esi
test eax, eax
jg near ptr loc_60dbbc
mov ax, word ptr ds:[unk_b6f858]
db 066h,03Dh,022h,00h ; cmp ax, 0x22
je near ptr loc_60dc3f
db 066h,03Dh,07h,00h ; cmp ax, 7
je near ptr loc_60dc3f
db 066h,03Dh,08h,00h ; cmp ax, 8
je near ptr loc_60dc3f
db 066h,03Dh,033h,00h ; cmp ax, 0x33
je near ptr loc_60dc3f
cmp dword ptr [edx + 05A0h], 028h
jne near ptr loc_60db5a
cmp dword ptr [esi + 0680h], 027h
jne near ptr loc_60db5a
mov eax, dword ptr [esi + 0480h]
mov byte ptr [eax + 020h], 8
jmp near ptr loc_60db65
loc_60da7c:
mov ecx, edi
call near ptr _ZN4CPad23CycleWeaponLeftJustDownEv
test al, al
je near ptr loc_60d9be
mov ax, word ptr ds:[unk_b6f858]
db 066h,03Dh,022h,00h ; cmp ax, 0x22
je near ptr loc_60d9be
db 066h,03Dh,07h,00h ; cmp ax, 7
je near ptr loc_60d9be
db 066h,03Dh,08h,00h ; cmp ax, 8
je near ptr loc_60d9be
db 066h,03Dh,033h,00h ; cmp ax, 0x33
je near ptr loc_60d9be
db 066h,03Dh,02Eh,00h ; cmp ax, 0x2e
je near ptr loc_60d9be
mov al, byte ptr [esi + 0718h]
mov ecx, dword ptr [esi + 0480h]
dec al
mov byte ptr [ecx + 020h], al
loc_60dad4:
mov eax, dword ptr [esi + 0480h]
mov cl, byte ptr [eax + 020h]
test cl, cl
jge short loc_60dae5
mov byte ptr [eax + 020h], 0Ch
loc_60dae5:
mov ecx, dword ptr [esi + 0480h]
mov al, byte ptr [ecx + 020h]
test al, al
je near ptr loc_60d9be
movsx edx, al
imul edx, edx, 01Ch
mov eax, dword ptr [edx + esi*1 + 05A0h]
test eax, eax
je short loc_60db4c
movsx eax, byte ptr [ecx + 020h]
imul eax, eax, 01Ch
lea ecx, [eax + esi*1 + 05A0h]
call near ptr _ZN7CWeapon21HasWeaponAmmoToBeUsedEv
test al, al
je short loc_60db4c
call near ptr _ZN10CGameLogic17IsCoopGameGoingOnEv
test al, al
je near ptr loc_60d9be
mov eax, dword ptr [esi + 0480h]
movsx ecx, byte ptr [eax + 020h]
imul ecx, ecx, 01Ch
lea ecx, [ecx + esi*1 + 05A0h]
call near ptr _ZN7CWeapon19CanBeUsedFor2PlayerEv
test al, al
jne near ptr loc_60d9be
loc_60db4c:
mov eax, dword ptr [esi + 0480h]
dec byte ptr [eax + 020h]
jmp near ptr loc_60dad4
loc_60db5a:
mov edx, dword ptr [esi + 0480h]
dec cl
mov byte ptr [edx + 020h], cl
loc_60db65:
mov eax, dword ptr [esi + 0480h]
lea ecx, [eax + 020h]
mov al, byte ptr [ecx]
test al, al
push ebx
jl short loc_60dbb8
mov edx, 5
db 08Dh,09Bh,00h,00h,00h,00h ; lea ebx, [ebx]
loc_60db80:
db 03Ah,0C2h ; cmp al, dl
jne short loc_60db8c
cmp dword ptr [esi + 062Ch], edx
je short loc_60dbbb
loc_60db8c:
movsx edi, al
imul edi, edi, 01Ch
mov ebx, dword ptr [edi + esi*1 + 05ACh]
test ebx, ebx
jle short loc_60dba9
cmp al, 012h
je short loc_60dba9
cmp al, 011h
je short loc_60dba9
cmp al, 010h
jne short loc_60dbbb
loc_60dba9:
dec byte ptr [ecx]
mov eax, dword ptr [esi + 0480h]
lea ecx, [eax + 020h]
mov al, byte ptr [ecx]
jns short loc_60db80
loc_60dbb8:
mov byte ptr [ecx], 0
loc_60dbbb:
pop ebx
loc_60dbbc:
mov eax, dword ptr [esi + 0480h]
mov cl, byte ptr [eax + 020h]
cmp cl, byte ptr [esi + 0718h]
je short loc_60dc3f
mov ecx, dword ptr [esi + 047Ch]
call near ptr _ZNK16CPedIntelligence13GetTaskUseGunEv
test eax, eax
je short loc_60dc0a
mov ecx, dword ptr [esi + 047Ch]
call near ptr _ZNK16CPedIntelligence13GetTaskUseGunEv
mov al, byte ptr [eax + 010h]
cmp al, 2
je short loc_60dc3f
cmp al, 3
je short loc_60dc3f
mov ecx, dword ptr [esi + 047Ch]
call near ptr _ZNK16CPedIntelligence13GetTaskUseGunEv
cmp byte ptr [eax + 010h], 4
jne short loc_60dc0a
mov ecx, dword ptr [eax + 02Ch]
test ecx, ecx
jne short loc_60dc3f
loc_60dc0a:
movsx edx, byte ptr [esi + 0718h]
push 0C47A0000h
push edx
mov ecx, esi
call near ptr _ZN4CPed17RemoveWeaponAnimsEif
mov eax, dword ptr [esi + 0480h]
movsx eax, byte ptr [eax + 020h]
cmp eax, -1
je short loc_60dc3f
imul eax, eax, 01Ch
mov ecx, dword ptr [eax + esi*1 + 05A0h]
push ecx
mov ecx, esi
call near ptr _ZN10CPlayerPed23MakeChangesForNewWeaponE11eWeaponType
loc_60dc3f:
pop edi
pop esi
ret 4
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
