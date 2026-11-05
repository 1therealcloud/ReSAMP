.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN4CPed19SetPedPositionInCarEv:near
extern _ZN4CPed31ReplaceWeaponWhenExitingVehicleEv:near
extern _ZNK4CPed8IsPlayerEv:near
extern fOne:byte
extern sub_647330:near
extern sub_64bde0:near
extern sub_64edd0:near
extern unk_969164:byte
public CTaskSimpleCarGetOut__m1C
public loc_64dcba
public loc_64dcc1
public loc_64dcfe
public loc_64dd18
public loc_64dd58
.text segment byte public use32 'CODE'
CTaskSimpleCarGetOut__m1C:
push ecx
push esi
mov esi, ecx
mov eax, dword ptr [esi + 014h]
test eax, eax
je short loc_64dcba
mov al, byte ptr [esi + 8]
test al, al
je short loc_64dcc1
mov al, byte ptr ds:[unk_969164]
test al, al
je short loc_64dcba
mov ecx, dword ptr [esp + 0Ch]
call near ptr _ZNK4CPed8IsPlayerEv
test al, al
je short loc_64dcba
mov eax, dword ptr [esi + 014h]
test eax, eax
je short loc_64dcba
and dword ptr [eax + 040h], 0FF7FFFFFh
mov eax, dword ptr [esi + 014h]
and dword ptr [eax + 040h], 0FFFBFFFFh
mov esi, dword ptr [esi + 014h]
or byte ptr [esi + 042Ah], 020h
loc_64dcba:
mov al, 1
pop esi
pop ecx
ret 4
loc_64dcc1:
mov eax, dword ptr [esi + 0Ch]
test eax, eax
push edi
mov edi, dword ptr [esp + 010h]
jne short loc_64dcfe
push edi
mov ecx, esi
call near ptr sub_64bde0
mov ecx, edi
call near ptr _ZN4CPed19SetPedPositionInCarEv
mov ecx, edi
call near ptr _ZN4CPed31ReplaceWeaponWhenExitingVehicleEv
mov eax, dword ptr [esi + 018h]
mov ecx, dword ptr [esi + 014h]
push eax
push ecx
call near ptr sub_64edd0
add esp, 8
mov byte ptr [esi + 9], al
pop edi
xor al, al
pop esi
pop ecx
ret 4
loc_64dcfe:
fld dword ptr [eax + 018h]
fcomp dword ptr ds:[fOne]
fnstsw ax
test ah, 044h
jp short loc_64dd18
or dword ptr [edi + 046Ch], 02000h
loc_64dd18:
mov al, byte ptr [esi + 9]
test al, al
je short loc_64dd58
mov al, byte ptr [esi + 010h]
test al, al
jne short loc_64dd58
lea edx, [esp + 8]
push edx
lea eax, [esp + 014h]
push eax
mov ecx, esi
call near ptr sub_647330
mov eax, dword ptr [esi + 0Ch]
fld dword ptr [eax + 020h]
mov ecx, dword ptr [esi + 014h]
movsx eax, word ptr [eax + 02Ch]
mov edx, dword ptr [ecx]
push ecx
fstp dword ptr [esp]
push eax
mov eax, dword ptr [esp + 018h]
push eax
mov eax, dword ptr [esi + 018h]
push eax
push edi
call dword ptr [edx + 070h]
loc_64dd58:
pop edi
xor al, al
pop esi
pop ecx
ret 4
.text ends
end
