.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _Z13FindPlayerPedi:near
extern _Z23FindPlayerCentreOfWorldi:near
extern _ZN11CPopulation11ManageDummyEP6CDummyRK7CVector:near
extern _ZN11CPopulation12ManageObjectEP7CObjectRK7CVector:near
extern _ZN6CPools13ms_pDummyPoolE:byte
extern _ZN6CPools14ms_pObjectPoolE:byte
extern _ZN6CWorld13PlayerInFocusE:byte
extern _ZNK16CPedIntelligence11GetTaskHoldEb:near
public _ZN11CPopulation19ManageAllPopulationEv
public loc_616103
public loc_616118
public loc_616142
public loc_616146
public loc_616158
public loc_61617b
public loc_61617f
.text segment byte public use32 'CODE'
_ZN11CPopulation19ManageAllPopulationEv:
sub esp, 0Ch
movzx eax, byte ptr ds:[_ZN6CWorld13PlayerInFocusE]
push ebx
push ebp
push esi
push edi
push eax
call near ptr _Z23FindPlayerCentreOfWorldi
mov ecx, dword ptr [eax]
mov edx, dword ptr [eax + 4]
mov eax, dword ptr [eax + 8]
xor ebp, ebp
push ebp
mov dword ptr [esp + 018h], ecx
mov dword ptr [esp + 01Ch], edx
mov dword ptr [esp + 020h], eax
call near ptr _Z13FindPlayerPedi
mov eax, dword ptr [eax + 047Ch]
add esp, 8
push ebp
mov ecx, eax
call near ptr _ZNK16CPedIntelligence11GetTaskHoldEb
mov esi, eax
test esi, esi
je short loc_616103
mov edx, dword ptr [esi]
mov ecx, esi
call dword ptr [edx + 010h]
cmp eax, 0133h
jne short loc_616103
mov esi, dword ptr [esi + 8]
mov al, byte ptr [esi + 036h]
and al, 7
cmp al, 4
jne short loc_616103
mov ebp, esi
loc_616103:
mov edi, dword ptr ds:[_ZN6CPools14ms_pObjectPoolE]
mov esi, dword ptr [edi + 8]
test esi, esi
je short loc_616146
mov ebx, esi
imul ebx, ebx, 019Ch
loc_616118:
mov ecx, dword ptr [edi + 4]
mov al, byte ptr [esi + ecx*1 - 1]
dec esi
sub ebx, 019Ch
test al, al
js short loc_616142
mov eax, dword ptr [edi]
add eax, ebx
je short loc_616142
cmp eax, ebp
je short loc_616142
lea edx, [esp + 010h]
push edx
push eax
call near ptr _ZN11CPopulation12ManageObjectEP7CObjectRK7CVector
add esp, 8
loc_616142:
test esi, esi
jne short loc_616118
loc_616146:
mov ebx, dword ptr ds:[_ZN6CPools13ms_pDummyPoolE]
mov esi, dword ptr [ebx + 8]
test esi, esi
je short loc_61617f
mov edi, esi
imul edi, edi, 038h
loc_616158:
mov eax, dword ptr [ebx + 4]
mov cl, byte ptr [esi + eax*1 - 1]
dec esi
sub edi, 038h
test cl, cl
js short loc_61617b
mov eax, dword ptr [ebx]
add eax, edi
je short loc_61617b
lea ecx, [esp + 010h]
push ecx
push eax
call near ptr _ZN11CPopulation11ManageDummyEP6CDummyRK7CVector
add esp, 8
loc_61617b:
test esi, esi
jne short loc_616158
loc_61617f:
pop edi
pop esi
pop ebp
pop ebx
add esp, 0Ch
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
