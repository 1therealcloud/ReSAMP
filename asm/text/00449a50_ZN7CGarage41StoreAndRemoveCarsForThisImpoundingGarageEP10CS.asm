.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN10CStoredCar8StoreCarEP8CVehicle:near
extern _ZN11CPlayerInfo24CancelPlayerEnteringCarsEP8CVehicle:near
extern _ZN6CPools15ms_pVehiclePoolE:byte
extern _ZN6CWorld13PlayerInFocusE:byte
extern _ZN6CWorld6RemoveEP7CEntity:near
extern _ZN6CWorld7PlayersE:byte
extern _ZN7CGarage19IsPointInsideGarageE7CVector:near
extern _ZN7CGarage32EntityHasASphereWayOutsideGarageEP7CEntityf:near
public _ZN7CGarage41StoreAndRemoveCarsForThisImpoundingGarageEP10CStoredCari
public loc_449a67
public loc_449a94
public loc_449ac0
public loc_449ac3
public loc_449afc
public loc_449b29
public loc_449b53
public loc_449b57
public loc_449b68
public loc_449b80
public loc_449b8b
.text segment byte public use32 'CODE'
_ZN7CGarage41StoreAndRemoveCarsForThisImpoundingGarageEP10CStoredCari:
sub esp, 0Ch
mov edx, dword ptr [esp + 010h]
push ebx
push ebp
push esi
mov dword ptr [esp + 010h], ecx
push edi
lea eax, [edx + 012h]
mov ecx, 4
loc_449a67:
mov word ptr [eax], 0
add eax, 040h
dec ecx
jne short loc_449a67
mov eax, dword ptr ds:[_ZN6CPools15ms_pVehiclePoolE]
mov edi, dword ptr [eax + 8]
xor ebx, ebx
test edi, edi
mov dword ptr [esp + 018h], eax
je near ptr loc_449b68
mov ebp, edi
imul ebp, ebp, 0A18h
mov dword ptr [esp + 010h], edx
loc_449a94:
mov ecx, dword ptr [eax + 4]
mov dl, byte ptr [edi + ecx*1 - 1]
dec edi
sub ebp, 0A18h
test dl, dl
js near ptr loc_449b57
mov esi, dword ptr [eax]
add esi, ebp
je near ptr loc_449b57
mov eax, dword ptr [esi + 014h]
test eax, eax
je short loc_449ac0
add eax, 030h
jmp short loc_449ac3
loc_449ac0:
lea eax, [esi + 4]
loc_449ac3:
mov ecx, dword ptr [eax]
sub esp, 0Ch
mov edx, esp
mov dword ptr [edx], ecx
mov ecx, dword ptr [eax + 4]
mov eax, dword ptr [eax + 8]
mov dword ptr [edx + 4], ecx
mov ecx, dword ptr [esp + 020h]
mov dword ptr [edx + 8], eax
call near ptr _ZN7CGarage19IsPointInsideGarageE7CVector
test al, al
je short loc_449b53
cmp byte ptr [esi + 04A4h], 2
je short loc_449b53
mov eax, dword ptr [esp + 024h]
cmp eax, 4
jl short loc_449afc
mov eax, 4
loc_449afc:
cmp ebx, eax
jge short loc_449b29
mov ecx, dword ptr [esp + 014h]
push 03F800000h
push esi
call near ptr _ZN7CGarage32EntityHasASphereWayOutsideGarageEP7CEntityf
test al, al
jne short loc_449b29
mov ecx, dword ptr [esp + 010h]
push esi
call near ptr _ZN10CStoredCar8StoreCarEP8CVehicle
mov eax, dword ptr [esp + 010h]
inc ebx
add eax, 040h
mov dword ptr [esp + 010h], eax
loc_449b29:
movzx ecx, byte ptr ds:[_ZN6CWorld13PlayerInFocusE]
imul ecx, ecx, 0190h
push esi
add ecx, offset _ZN6CWorld7PlayersE
call near ptr _ZN11CPlayerInfo24CancelPlayerEnteringCarsEP8CVehicle
push esi
call near ptr _ZN6CWorld6RemoveEP7CEntity
mov edx, dword ptr [esi]
add esp, 4
push 1
mov ecx, esi
call dword ptr [edx]
loc_449b53:
mov eax, dword ptr [esp + 018h]
loc_449b57:
test edi, edi
jne near ptr loc_449a94
cmp ebx, 4
jge short loc_449b8b
mov edx, dword ptr [esp + 020h]
loc_449b68:
mov eax, ebx
shl eax, 6
lea ecx, [eax + edx*1 + 012h]
mov eax, 4
sub eax, ebx
jmp short loc_449b80
db 08Dh,09Bh,00h,00h,00h,00h ; lea ebx, [ebx]
loc_449b80:
mov word ptr [ecx], 0
add ecx, 040h
dec eax
jne short loc_449b80
loc_449b8b:
pop edi
pop esi
pop ebp
pop ebx
add esp, 0Ch
ret 8
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
