.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN12CFireManager15FindNearestFireERK7CVectorbb:near
extern _ZNK26CTaskComplexDriveFireTruck13CreateSubTaskEiP4CPed:near
extern gFireManager:byte
public CTaskComplexDriveFireTruck__m24
public loc_65b173
public loc_65b176
public loc_65b19e
public loc_65b1ad
public loc_65b1bf
.text segment byte public use32 'CODE'
CTaskComplexDriveFireTruck__m24:
push esi
push edi
mov edi, dword ptr [esp + 0Ch]
mov eax, dword ptr [edi + 046Ch]
test ah, 1
mov esi, ecx
je short loc_65b1bf
mov eax, dword ptr [edi + 058Ch]
test eax, eax
je short loc_65b1bf
mov al, byte ptr [esi + 010h]
test al, al
je short loc_65b1ad
mov eax, dword ptr [esi + 0Ch]
mov ecx, dword ptr [eax + 014h]
test ecx, ecx
je short loc_65b173
lea eax, [ecx + 030h]
jmp short loc_65b176
loc_65b173:
add eax, 4
loc_65b176:
push 1
push 1
push eax
mov ecx, offset gFireManager
call near ptr _ZN12CFireManager15FindNearestFireERK7CVectorbb
test eax, eax
mov dword ptr [esi + 018h], eax
mov ecx, esi
push edi
je short loc_65b19e
push 02C6h
call near ptr _ZNK26CTaskComplexDriveFireTruck13CreateSubTaskEiP4CPed
pop edi
pop esi
ret 4
loc_65b19e:
push 02C7h
call near ptr _ZNK26CTaskComplexDriveFireTruck13CreateSubTaskEiP4CPed
pop edi
pop esi
ret 4
loc_65b1ad:
push edi
push 02C5h
mov ecx, esi
call near ptr _ZNK26CTaskComplexDriveFireTruck13CreateSubTaskEiP4CPed
pop edi
pop esi
ret 4
loc_65b1bf:
push edi
push 0516h
mov ecx, esi
call near ptr _ZNK26CTaskComplexDriveFireTruck13CreateSubTaskEiP4CPed
pop edi
pop esi
ret 4
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
