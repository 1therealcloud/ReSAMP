.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN6CPools15ms_pVehiclePoolE:byte
extern _ZN7CEntity11GetColModelEv:near
extern _ZN7CGarage18IsEntityTouching3DEP7CEntity:near
extern _ZN7CGarage19IsPointInsideGarageE7CVectorf:near
extern _ZmlRK7CMatrixRK7CVector:near
public CGarage__IsAnyOtherCarTouchingGarage
public loc_44912c
public loc_449130
public loc_44919b
public loc_4491b6
public loc_4491f3
public loc_4491f7
public loc_4491ff
public loc_44920b
.text segment byte public use32 'CODE'
CGarage__IsAnyOtherCarTouchingGarage:
sub esp, 020h
push ebx
push ebp
push esi
push edi
mov edi, dword ptr ds:[_ZN6CPools15ms_pVehiclePoolE]
mov esi, dword ptr [edi + 8]
test esi, esi
mov ebp, ecx
mov dword ptr [esp + 01Ch], ebp
mov dword ptr [esp + 014h], edi
je near ptr loc_4491ff
mov eax, esi
imul eax, eax, 0A18h
jmp short loc_449130
loc_44912c:
mov eax, dword ptr [esp + 018h]
loc_449130:
mov ecx, dword ptr [edi + 4]
mov dl, byte ptr [ecx + esi*1 - 1]
dec esi
sub eax, 0A18h
test dl, dl
mov dword ptr [esp + 020h], esi
mov dword ptr [esp + 018h], eax
js near ptr loc_4491f7
mov ebx, dword ptr [edi]
add ebx, eax
je near ptr loc_4491f7
cmp ebx, dword ptr [esp + 034h]
je near ptr loc_4491f7
mov dl, byte ptr [ebx + 036h]
and dl, 0F8h
cmp dl, 028h
je near ptr loc_4491f7
push ebx
mov ecx, ebp
call near ptr _ZN7CGarage18IsEntityTouching3DEP7CEntity
test al, al
je short loc_4491f7
mov ecx, ebx
call near ptr _ZN7CEntity11GetColModelEv
mov edi, dword ptr [eax + 02Ch]
cmp word ptr [edi], 0
mov dword ptr [esp + 010h], 0
jle short loc_4491f3
mov edx, dword ptr [edi + 8]
xor esi, esi
lea ecx, [ecx]
loc_44919b:
mov eax, dword ptr [ebx + 014h]
lea ecx, [edx + esi*1]
push ecx
push eax
lea edx, [esp + 02Ch]
push edx
call near ptr _ZmlRK7CMatrixRK7CVector
mov edx, dword ptr [edi + 8]
mov ecx, dword ptr [edx + esi*1 + 0Ch]
mov ebp, dword ptr [eax]
loc_4491b6:
add esp, 0Ch
push ecx
sub esp, 0Ch
mov ecx, esp
mov dword ptr [ecx], ebp
mov ebp, dword ptr [eax + 4]
mov eax, dword ptr [eax + 8]
mov dword ptr [ecx + 4], ebp
mov ebp, dword ptr [esp + 02Ch]
mov dword ptr [ecx + 8], eax
mov ecx, ebp
call near ptr _ZN7CGarage19IsPointInsideGarageE7CVectorf
test al, al
jne short loc_44920b
mov eax, dword ptr [esp + 010h]
movsx ecx, word ptr [edi]
inc eax
add esi, 014h
cmp eax, ecx
mov dword ptr [esp + 010h], eax
jl short loc_44919b
mov esi, dword ptr [esp + 020h]
loc_4491f3:
mov edi, dword ptr [esp + 014h]
loc_4491f7:
test esi, esi
jne near ptr loc_44912c
loc_4491ff:
xor al, al
pop edi
pop esi
pop ebp
pop ebx
add esp, 020h
ret 4
loc_44920b:
pop edi
pop esi
pop ebp
mov al, 1
pop ebx
add esp, 020h
ret 4
jl short loc_4491b6
sti
db 0FFh,0AAh,090h,090h,090h,090h ; jmp ptr [edx - 0x6f6f6f70]
.text ends
end
