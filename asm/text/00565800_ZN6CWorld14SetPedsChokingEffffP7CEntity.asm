.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern CVector__Sub:near
extern _ZN4CPed17GetLocalDirectionERK9CVector2D:near
extern _ZN6CPools11ms_pPedPoolE:byte
extern _ZN7CWeapon19GenerateDamageEventEP4CPedP7CEntity11eWeaponTypei14ePedPieceTypesi:near
extern fZero:byte
extern unk_858c80:byte
public _ZN6CWorld14SetPedsChokingEffffP7CEntity
public loc_565828
public loc_565899
public loc_5658b7
public loc_5658c2
public loc_5658c9
public loc_5658d0
public loc_5658eb
public loc_565908
public loc_565912
public loc_565919
public loc_56591f
public loc_565938
public loc_565956
public loc_565961
public loc_565968
public loc_56596f
public loc_56599c
public loc_5659dd
public loc_5659e8
.text segment byte public use32 'CODE'
_ZN6CWorld14SetPedsChokingEffffP7CEntity:
sub esp, 024h
mov edx, dword ptr ds:[_ZN6CPools11ms_pPedPoolE]
push edi
mov edi, dword ptr [edx + 8]
test edi, edi
mov dword ptr [esp + 4], edx
je near ptr loc_5659e8
push ebx
mov ebx, dword ptr [esp + 040h]
push ebp
mov ebp, edi
push esi
imul ebp, ebp, 07C4h
loc_565828:
mov eax, dword ptr [edx + 4]
mov cl, byte ptr [edi + eax*1 - 1]
dec edi
sub ebp, 07C4h
test cl, cl
js near ptr loc_5659dd
mov esi, dword ptr [edx]
add esi, ebp
je near ptr loc_5659dd
cmp dword ptr [esi + 0530h], 037h
je near ptr loc_5659dd
mov eax, dword ptr [esi + 046Ch]
test ah, 1
jne near ptr loc_5659dd
mov eax, dword ptr [esi + 0730h]
test eax, eax
jne near ptr loc_5659dd
test dword ptr [esi + 040h], 080000h
jne near ptr loc_5659dd
cmp byte ptr [esi + 0484h], 2
je near ptr loc_5659dd
mov ecx, dword ptr [esi + 014h]
test ecx, ecx
lea eax, [ecx + 030h]
jne short loc_565899
lea eax, [esi + 4]
loc_565899:
fld dword ptr [eax + 8]
fsub dword ptr [esp + 040h]
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 5
lea eax, [ecx + 030h]
jp short loc_5658c2
test ecx, ecx
jne short loc_5658b7
lea eax, [esi + 4]
loc_5658b7:
fld dword ptr [eax + 8]
fsub dword ptr [esp + 040h]
fchs
jmp short loc_5658d0
loc_5658c2:
test ecx, ecx
jne short loc_5658c9
lea eax, [esi + 4]
loc_5658c9:
fld dword ptr [eax + 8]
fsub dword ptr [esp + 040h]
loc_5658d0:
fcomp dword ptr ds:[unk_858c80]
fnstsw ax
test ah, 5
jp near ptr loc_5659dd
test ecx, ecx
lea eax, [ecx + 030h]
jne short loc_5658eb
lea eax, [esi + 4]
loc_5658eb:
fld dword ptr [eax]
fsub dword ptr [esp + 038h]
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 5
lea eax, [ecx + 030h]
jp short loc_565912
test ecx, ecx
jne short loc_565908
lea eax, [esi + 4]
loc_565908:
fld dword ptr [eax]
fsub dword ptr [esp + 038h]
fchs
jmp short loc_56591f
loc_565912:
test ecx, ecx
jne short loc_565919
lea eax, [esi + 4]
loc_565919:
fld dword ptr [eax]
fsub dword ptr [esp + 038h]
loc_56591f:
fcomp dword ptr [esp + 044h]
fnstsw ax
test ah, 5
jp near ptr loc_5659dd
test ecx, ecx
lea eax, [ecx + 030h]
jne short loc_565938
lea eax, [esi + 4]
loc_565938:
fld dword ptr [eax + 4]
fsub dword ptr [esp + 03Ch]
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 5
lea eax, [ecx + 030h]
jp short loc_565961
test ecx, ecx
jne short loc_565956
lea eax, [esi + 4]
loc_565956:
fld dword ptr [eax + 4]
fsub dword ptr [esp + 03Ch]
fchs
jmp short loc_56596f
loc_565961:
test ecx, ecx
jne short loc_565968
lea eax, [esi + 4]
loc_565968:
fld dword ptr [eax + 4]
fsub dword ptr [esp + 03Ch]
loc_56596f:
fcomp dword ptr [esp + 044h]
fnstsw ax
test ah, 5
jp short loc_5659dd
test ecx, ecx
mov edx, dword ptr [esp + 038h]
mov eax, dword ptr [esp + 03Ch]
mov dword ptr [esp + 01Ch], edx
mov edx, dword ptr [esp + 040h]
mov dword ptr [esp + 020h], eax
mov dword ptr [esp + 024h], edx
lea eax, [ecx + 030h]
jne short loc_56599c
lea eax, [esi + 4]
loc_56599c:
lea ecx, [esp + 01Ch]
push ecx
push eax
lea edx, [esp + 030h]
push edx
call near ptr CVector__Sub
mov ecx, dword ptr [eax]
mov dword ptr [esp + 020h], ecx
mov edx, dword ptr [eax + 4]
add esp, 0Ch
lea eax, [esp + 014h]
push eax
mov ecx, esi
mov dword ptr [esp + 01Ch], edx
call near ptr _ZN4CPed17GetLocalDirectionERK9CVector2D
push eax
push 3
push 1
push 011h
push ebx
push esi
call near ptr _ZN7CWeapon19GenerateDamageEventEP4CPedP7CEntity11eWeaponTypei14ePedPieceTypesi
mov edx, dword ptr [esp + 028h]
add esp, 018h
loc_5659dd:
test edi, edi
jne near ptr loc_565828
pop esi
pop ebp
pop ebx
loc_5659e8:
pop edi
add esp, 024h
ret
db 090h,090h,090h
.text ends
end
