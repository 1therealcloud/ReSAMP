.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN6CPools15ms_pVehiclePoolE:byte
extern _ZN6CWorld6RemoveEP7CEntity:near
extern _ZN7CEntity11GetColModelEv:near
extern _ZN7CGarage18IsEntityTouching3DEP7CEntity:near
extern _ZN7CGarage19IsPointInsideGarageE7CVectorf:near
extern _ZmlRK7CMatrixRK7CVector:near
public CGarage__TidyUpGarageClose
public loc_449d43
public loc_449d50
public loc_449d7a
public loc_449dc4
public loc_449e0a
public loc_449e29
public loc_449e3b
public loc_449e55
.text segment byte public use32 'CODE'
CGarage__TidyUpGarageClose:
sub esp, 024h
push ebx
push ebp
mov ebx, ecx
mov ecx, dword ptr ds:[_ZN6CPools15ms_pVehiclePoolE]
push esi
mov esi, dword ptr [ecx + 8]
dec esi
push edi
mov dword ptr [esp + 024h], ebx
mov dword ptr [esp + 020h], ecx
mov dword ptr [esp + 014h], esi
je near ptr loc_449e55
mov eax, esi
imul eax, eax, 0A18h
mov dword ptr [esp + 01Ch], eax
jmp short loc_449d50
loc_449d43:
mov ecx, dword ptr [esp + 020h]
jmp short loc_449d50
db 08Dh,0A4h,024h,00h,00h,00h,00h ; lea esp, [esp]
loc_449d50:
mov edx, dword ptr [ecx + 4]
test byte ptr [esi + edx*1], 080h
jne near ptr loc_449e3b
mov ebp, dword ptr [ecx]
add ebp, eax
je near ptr loc_449e3b
mov eax, dword ptr [ebp + 0590h]
test eax, eax
je short loc_449d7a
cmp eax, 9
jne near ptr loc_449e3b
loc_449d7a:
mov al, byte ptr [ebp + 036h]
and al, 0F8h
cmp al, 028h
jne near ptr loc_449e3b
push ebp
mov ecx, ebx
call near ptr _ZN7CGarage18IsEntityTouching3DEP7CEntity
test al, al
je near ptr loc_449e3b
mov al, byte ptr [ebx + 04Dh]
test al, al
mov byte ptr [esp + 013h], 0
je near ptr loc_449e29
mov ecx, ebp
call near ptr _ZN7CEntity11GetColModelEv
mov edi, dword ptr [eax + 02Ch]
cmp word ptr [edi], 0
mov dword ptr [esp + 018h], 0
jle short loc_449e3b
mov edx, dword ptr [edi + 8]
xor esi, esi
loc_449dc4:
mov eax, dword ptr [ebp + 014h]
lea ecx, [esi + edx*1]
push ecx
push eax
lea edx, [esp + 030h]
push edx
call near ptr _ZmlRK7CMatrixRK7CVector
mov edx, dword ptr [edi + 8]
mov ecx, dword ptr [esi + edx*1 + 0Ch]
mov ebx, dword ptr [eax]
add esp, 0Ch
push ecx
sub esp, 0Ch
mov ecx, esp
mov dword ptr [ecx], ebx
mov ebx, dword ptr [eax + 4]
mov eax, dword ptr [eax + 8]
mov dword ptr [ecx + 4], ebx
mov ebx, dword ptr [esp + 034h]
mov dword ptr [ecx + 8], eax
mov ecx, ebx
call near ptr _ZN7CGarage19IsPointInsideGarageE7CVectorf
test al, al
jne short loc_449e0a
mov byte ptr [esp + 013h], 1
loc_449e0a:
mov eax, dword ptr [esp + 018h]
movsx ecx, word ptr [edi]
inc eax
add esi, 014h
cmp eax, ecx
mov dword ptr [esp + 018h], eax
jl short loc_449dc4
mov al, byte ptr [esp + 013h]
test al, al
mov esi, dword ptr [esp + 014h]
je short loc_449e3b
loc_449e29:
push ebp
call near ptr _ZN6CWorld6RemoveEP7CEntity
mov edx, dword ptr [ebp]
add esp, 4
push 1
mov ecx, ebp
call dword ptr [edx]
loc_449e3b:
mov eax, dword ptr [esp + 01Ch]
dec esi
sub eax, 0A18h
test esi, esi
mov dword ptr [esp + 014h], esi
mov dword ptr [esp + 01Ch], eax
jne near ptr loc_449d43
loc_449e55:
pop edi
pop esi
pop ebp
pop ebx
add esp, 024h
ret
db 090h,090h,090h
.text ends
end
