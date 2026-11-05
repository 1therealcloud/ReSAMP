.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN10Interior_c14GetBoundingBoxEP17FurnitureEntity_cP7CVector:near
extern _ZN10Interior_c18GetFurnitureEntityEP7CEntity:near
public _ZN17InteriorManager_c14GetBoundingBoxEP7CEntityP7CVecto
public loc_5980a2
public loc_5980a7
public loc_5980b7
public loc_5980c7
public loc_5980d0
.text segment byte public use32 'CODE'
_ZN17InteriorManager_c14GetBoundingBoxEP7CEntityP7CVecto:
push ebx
mov ebx, dword ptr [ecx + 0428Ch]
test ebx, ebx
push ebp
push esi
push edi
je short loc_5980c7
mov ebp, dword ptr [esp + 014h]
loc_5980a2:
xor esi, esi
lea edi, [ebx + 010h]
loc_5980a7:
mov ecx, dword ptr [edi]
test ecx, ecx
je short loc_5980b7
push ebp
call near ptr _ZN10Interior_c18GetFurnitureEntityEP7CEntity
test eax, eax
jne short loc_5980d0
loc_5980b7:
inc esi
add edi, 4
cmp esi, 8
jl short loc_5980a7
mov ebx, dword ptr [ebx + 4]
test ebx, ebx
jne short loc_5980a2
loc_5980c7:
pop edi
pop esi
pop ebp
xor al, al
pop ebx
ret 8
loc_5980d0:
mov ecx, dword ptr [esp + 018h]
push ecx
mov ecx, dword ptr [ebx + esi*4 + 010h]
push eax
call near ptr _ZN10Interior_c14GetBoundingBoxEP17FurnitureEntity_cP7CVector
pop edi
pop esi
pop ebp
pop ebx
ret 8
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
