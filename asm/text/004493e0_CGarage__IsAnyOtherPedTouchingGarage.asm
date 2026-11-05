.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN6CPools11ms_pPedPoolE:byte
extern _ZN7CEntity11GetColModelEv:near
extern _ZN7CGarage18IsEntityTouching3DEP7CEntity:near
extern _ZN7CGarage19IsPointInsideGarageE7CVectorf:near
extern _ZmlRK7CMatrixRK7CVector:near
public CGarage__IsAnyOtherPedTouchingGarage
public loc_44940c
public loc_449410
public loc_44946c
public loc_4494c3
public loc_4494c7
public loc_4494cf
public loc_4494db
.text segment byte public use32 'CODE'
CGarage__IsAnyOtherPedTouchingGarage:
sub esp, 020h
push ebx
push ebp
push esi
push edi
mov edi, dword ptr ds:[_ZN6CPools11ms_pPedPoolE]
mov esi, dword ptr [edi + 8]
test esi, esi
mov ebp, ecx
mov dword ptr [esp + 01Ch], ebp
mov dword ptr [esp + 014h], edi
je near ptr loc_4494cf
mov eax, esi
imul eax, eax, 07C4h
jmp short loc_449410
loc_44940c:
mov eax, dword ptr [esp + 018h]
loc_449410:
mov ecx, dword ptr [edi + 4]
mov dl, byte ptr [ecx + esi*1 - 1]
dec esi
sub eax, 07C4h
test dl, dl
mov dword ptr [esp + 020h], esi
mov dword ptr [esp + 018h], eax
js near ptr loc_4494c7
mov ebx, dword ptr [edi]
add ebx, eax
je near ptr loc_4494c7
cmp ebx, dword ptr [esp + 034h]
je near ptr loc_4494c7
push ebx
mov ecx, ebp
call near ptr _ZN7CGarage18IsEntityTouching3DEP7CEntity
test al, al
je short loc_4494c7
mov ecx, ebx
call near ptr _ZN7CEntity11GetColModelEv
mov edi, dword ptr [eax + 02Ch]
cmp word ptr [edi], 0
mov dword ptr [esp + 010h], 0
jle short loc_4494c3
mov edx, dword ptr [edi + 8]
xor esi, esi
lea ebx, [ebx]
loc_44946c:
mov eax, dword ptr [ebx + 014h]
add edx, esi
push edx
push eax
lea eax, [esp + 02Ch]
push eax
call near ptr _ZmlRK7CMatrixRK7CVector
mov edx, dword ptr [edi + 8]
mov ecx, dword ptr [edx + esi*1 + 0Ch]
mov ebp, dword ptr [eax]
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
jne short loc_4494db
mov eax, dword ptr [esp + 010h]
movsx ecx, word ptr [edi]
inc eax
add esi, 014h
cmp eax, ecx
mov dword ptr [esp + 010h], eax
jl short loc_44946c
mov esi, dword ptr [esp + 020h]
loc_4494c3:
mov edi, dword ptr [esp + 014h]
loc_4494c7:
test esi, esi
jne near ptr loc_44940c
loc_4494cf:
xor al, al
pop edi
pop esi
pop ebp
pop ebx
add esp, 020h
ret 4
loc_4494db:
pop edi
pop esi
pop ebp
mov al, 1
pop ebx
add esp, 020h
ret 4
db 010h,0BDh,0FBh,0FFh,090h,090h,090h,090h,090h
.text ends
end
