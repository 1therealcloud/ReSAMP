.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZNK26CTaskComplexDriveFireTruck13CreateSubTaskEiP4CPed:near
public CTaskComplexDriveFireTruck__m20
public loc_65b0c9
public loc_65b0e5
public loc_65b0f4
public loc_65b112
public loc_65b12f
.text segment byte public use32 'CODE'
CTaskComplexDriveFireTruck__m20:
push esi
mov esi, ecx
mov ecx, dword ptr [esi + 8]
mov eax, dword ptr [ecx]
push edi
xor edi, edi
call dword ptr [eax + 010h]
cmp eax, 02C6h
jg short loc_65b112
je short loc_65b0f4
cmp eax, 06Dh
je short loc_65b0c9
cmp eax, 02C5h
jne short loc_65b12f
mov ecx, dword ptr [esp + 0Ch]
push ecx
push 0516h
mov ecx, esi
call near ptr _ZNK26CTaskComplexDriveFireTruck13CreateSubTaskEiP4CPed
pop edi
pop esi
ret 4
loc_65b0c9:
mov eax, dword ptr [esp + 0Ch]
mov ecx, dword ptr [eax + 046Ch]
test ch, 1
push eax
mov ecx, esi
je short loc_65b0e5
mov edx, dword ptr [esi]
call dword ptr [edx + 024h]
pop edi
pop esi
ret 4
loc_65b0e5:
push 0516h
call near ptr _ZNK26CTaskComplexDriveFireTruck13CreateSubTaskEiP4CPed
pop edi
pop esi
ret 4
loc_65b0f4:
mov eax, dword ptr [esp + 0Ch]
mov ecx, dword ptr [eax + 046Ch]
test ch, 1
push eax
mov ecx, esi
je short loc_65b0e5
push 06Dh
call near ptr _ZNK26CTaskComplexDriveFireTruck13CreateSubTaskEiP4CPed
pop edi
pop esi
ret 4
loc_65b112:
cmp eax, 02C7h
jne short loc_65b12f
mov eax, dword ptr [esp + 0Ch]
push eax
push 0516h
mov ecx, esi
call near ptr _ZNK26CTaskComplexDriveFireTruck13CreateSubTaskEiP4CPed
pop edi
pop esi
ret 4
loc_65b12f:
mov eax, edi
pop edi
pop esi
ret 4
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
