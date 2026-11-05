.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN10CModelInfo16ms_modelInfoPtrsE:byte
extern _ZN7CEntity17RegisterReferenceEPPS_:near
extern _ZN9CPhysical15AddToMovingListEv:near
extern _ZmlRK7CMatrixRK7CVector:near
extern sub_556030:near
public sub_5569c0
public loc_5569e9
public loc_556a56
public loc_556a5f
public loc_556a98
public loc_556ab8
public loc_556ac9
.text segment byte public use32 'CODE'
sub_5569c0:
sub esp, 018h
push ebx
push esi
mov ebx, ecx
mov eax, dword ptr [ebx + 0318h]
lea esi, [ebx + 0318h]
push edi
mov edi, dword ptr [esp + 028h]
cmp eax, edi
je near ptr loc_556ac9
test eax, eax
je short loc_5569e9
call near ptr sub_556030
loc_5569e9:
push esi
mov ecx, edi
mov dword ptr [esi], edi
call near ptr _ZN7CEntity17RegisterReferenceEPPS_
movsx eax, word ptr [edi + 022h]
mov ecx, dword ptr [eax*4 + _ZN10CModelInfo16ms_modelInfoPtrsE]
mov edx, dword ptr [ecx + 014h]
mov eax, dword ptr [esi]
lea ecx, [esp + 0Ch]
fld dword ptr [edx + 014h]
mov dword ptr [esp + 0Ch], 0
fstp dword ptr [esp + 014h]
mov dword ptr [esp + 010h], 0
mov eax, dword ptr [eax + 014h]
push ecx
push eax
lea edx, [esp + 020h]
push edx
call near ptr _ZmlRK7CMatrixRK7CVector
fld dword ptr [eax + 8]
mov ecx, dword ptr [ebx + 0314h]
fld dword ptr [eax + 4]
add esp, 0Ch
fld dword ptr [eax]
mov eax, dword ptr [ecx + 014h]
test eax, eax
je short loc_556a56
fstp dword ptr [eax + 030h]
mov eax, dword ptr [ecx + 014h]
fstp dword ptr [eax + 034h]
mov ecx, dword ptr [ecx + 014h]
fstp dword ptr [ecx + 038h]
jmp short loc_556a5f
loc_556a56:
fstp dword ptr [ecx + 4]
fstp dword ptr [ecx + 8]
fstp dword ptr [ecx + 0Ch]
loc_556a5f:
mov eax, dword ptr [ebx + 0314h]
and dword ptr [eax + 01Ch], 0FFFFFFFEh
mov eax, dword ptr [esi]
or dword ptr [eax + 040h], 02000000h
mov al, byte ptr [edi + 036h]
xor edx, edx
mov dl, al
and edx, 7
mov ecx, edx
sub ecx, 2
je short loc_556ab8
sub ecx, 2
jne short loc_556ac9
mov ecx, dword ptr [esi]
mov eax, dword ptr [ecx + 01Ch]
test al, 4
jne short loc_556a98
test eax, 040000h
je short loc_556ac9
loc_556a98:
mov eax, dword ptr [ecx]
push 0
call dword ptr [eax + 010h]
mov ecx, dword ptr [esi]
call near ptr _ZN9CPhysical15AddToMovingListEv
mov ecx, dword ptr [esi]
pop edi
pop esi
mov byte ptr [ecx + 0B8h], 0
pop ebx
add esp, 018h
ret 4
loc_556ab8:
mov dl, al
and dl, 0F8h
cmp dl, 010h
jne short loc_556ac9
and al, 7
or al, 018h
mov byte ptr [edi + 036h], al
loc_556ac9:
pop edi
pop esi
pop ebx
add esp, 018h
ret 4
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
