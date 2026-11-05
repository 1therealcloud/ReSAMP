.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _Z15TransformPointsP5RwV3diRK7CMatrixPKS_:near
extern _ZN10CCollision13TestSphereBoxERK7CSphereRK4CBox:near
extern _ZN10CPlaceable14AllocateMatrixEv:near
extern _ZN4CBox3SetERK7CVectorS2_:near
extern _ZN4CBox6RecalcEv:near
extern _ZN7CEntity11GetColModelEv:near
extern _ZN7CSphere3SetEfRK7CVector:near
extern _ZN9CPlantMgr45_ProcessEntryCollisionDataSections_AddLocTrisEP17CPlantColEntEntryRK7CVectoriii:near
extern _ZN9CPlantMgr48_ProcessEntryCollisionDataSections_RemoveLocTrisEP17CPlantColEntEntryRK7CVectoriii:near
extern _ZNK16CSimpleTransform12UpdateMatrixEP7CMatrix:near
public _ZN9CPlantMgr34_ProcessEntryCollisionDataSectionsEP17CPlantColEntEntryRK7CVectori
public loc_5dcda6
public loc_5dcdaf
public loc_5dcdf0
public loc_5dce43
public loc_5dceb9
public loc_5dcedd
public loc_5dcef3
.text segment byte public use32 'CODE'
_ZN9CPlantMgr34_ProcessEntryCollisionDataSectionsEP17CPlantColEntEntryRK7CVectori:
sub esp, 060h
push ebx
push esi
mov esi, dword ptr [esp + 06Ch]
mov ebx, dword ptr [esi]
push edi
mov ecx, ebx
call near ptr _ZN7CEntity11GetColModelEv
mov edi, dword ptr [eax + 02Ch]
test edi, edi
je short loc_5dcda6
movzx esi, word ptr [esi + 8]
movsx eax, word ptr [edi + 4]
cmp eax, esi
je short loc_5dcdaf
loc_5dcda6:
pop edi
pop esi
xor al, al
pop ebx
add esp, 060h
ret
loc_5dcdaf:
mov ecx, dword ptr [esp + 078h]
mov edx, dword ptr [esp + 070h]
push ebp
mov ebp, dword ptr [esp + 078h]
dec esi
push esi
push 0
push ecx
push ebp
push edx
call near ptr _ZN9CPlantMgr48_ProcessEntryCollisionDataSections_RemoveLocTrisEP17CPlantColEntEntryRK7CVectoriii
mov al, byte ptr [edi + 7]
add esp, 014h
test al, 2
je near ptr loc_5dcedd
mov eax, dword ptr [edi + 018h]
mov eax, dword ptr [eax - 4]
test eax, eax
jle near ptr loc_5dcef3
mov dword ptr [esp + 010h], 0
mov dword ptr [esp + 014h], eax
loc_5dcdf0:
mov edx, dword ptr [esp + 010h]
mov esi, dword ptr [edi + 018h]
sub esi, edx
sub esi, 020h
mov ecx, esi
mov edx, dword ptr [ecx]
mov dword ptr [esp + 028h], edx
mov eax, dword ptr [ecx + 4]
mov dword ptr [esp + 02Ch], eax
mov ecx, dword ptr [ecx + 8]
mov dword ptr [esp + 030h], ecx
lea edx, [esi + 0Ch]
mov eax, dword ptr [edx]
mov dword ptr [esp + 034h], eax
mov ecx, dword ptr [edx + 4]
mov eax, dword ptr [ebx + 014h]
test eax, eax
mov dword ptr [esp + 038h], ecx
mov edx, dword ptr [edx + 8]
mov dword ptr [esp + 03Ch], edx
jne short loc_5dce43
mov ecx, ebx
call near ptr _ZN10CPlaceable14AllocateMatrixEv
mov eax, dword ptr [ebx + 014h]
push eax
lea ecx, [ebx + 4]
call near ptr _ZNK16CSimpleTransform12UpdateMatrixEP7CMatrix
loc_5dce43:
mov edx, dword ptr [ebx + 014h]
lea ecx, [esp + 028h]
push ecx
push edx
lea eax, [esp + 048h]
push 2
push eax
call near ptr _Z15TransformPointsP5RwV3diRK7CMatrixPKS_
add esp, 010h
lea ecx, [esp + 04Ch]
push ecx
lea edx, [esp + 044h]
push edx
lea ecx, [esp + 060h]
call near ptr _ZN4CBox3SetERK7CVectorS2_
lea ecx, [esp + 058h]
call near ptr _ZN4CBox6RecalcEv
push ebp
push 042C80000h
lea ecx, [esp + 020h]
call near ptr _ZN7CSphere3SetEfRK7CVector
lea eax, [esp + 058h]
push eax
lea ecx, [esp + 01Ch]
push ecx
call near ptr _ZN10CCollision13TestSphereBoxERK7CSphereRK4CBox
add esp, 8
test al, al
je short loc_5dceb9
movsx edx, word ptr [esi + 01Ah]
movsx eax, word ptr [esi + 018h]
mov ecx, dword ptr [esp + 07Ch]
push edx
mov edx, dword ptr [esp + 078h]
push eax
push ecx
push ebp
push edx
call near ptr _ZN9CPlantMgr45_ProcessEntryCollisionDataSections_AddLocTrisEP17CPlantColEntEntryRK7CVectoriii
add esp, 014h
loc_5dceb9:
mov ecx, dword ptr [esp + 010h]
mov eax, dword ptr [esp + 014h]
add ecx, 01Ch
dec eax
mov dword ptr [esp + 010h], ecx
mov dword ptr [esp + 014h], eax
jne near ptr loc_5dcdf0
pop ebp
pop edi
pop esi
mov al, 1
pop ebx
add esp, 060h
ret
loc_5dcedd:
mov eax, dword ptr [esp + 07Ch]
mov ecx, dword ptr [esp + 074h]
push esi
push 0
push eax
push ebp
push ecx
call near ptr _ZN9CPlantMgr45_ProcessEntryCollisionDataSections_AddLocTrisEP17CPlantColEntEntryRK7CVectoriii
add esp, 014h
loc_5dcef3:
pop ebp
pop edi
pop esi
mov al, 1
pop ebx
add esp, 060h
ret
db 090h,090h,090h
.text ends
end
