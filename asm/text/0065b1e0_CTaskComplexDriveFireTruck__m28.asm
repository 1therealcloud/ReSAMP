.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN12CFireManager15FindNearestFireERK7CVectorbb:near
extern _ZNK26CTaskComplexDriveFireTruck13CreateSubTaskEiP4CPed:near
extern gFireManager:byte
public CTaskComplexDriveFireTruck__m28
public loc_65b23d
public loc_65b240
public loc_65b268
public loc_65b291
public loc_65b2b6
public loc_65b2b9
public loc_65b2dc
public loc_65b2e6
.text segment byte public use32 'CODE'
CTaskComplexDriveFireTruck__m28:
push ebx
push esi
push edi
mov edi, dword ptr [esp + 010h]
mov eax, dword ptr [edi + 046Ch]
test ah, 1
mov esi, ecx
mov ebx, dword ptr [esi + 8]
je near ptr loc_65b2dc
mov eax, dword ptr [edi + 058Ch]
test eax, eax
je near ptr loc_65b2dc
mov eax, dword ptr [ebx]
mov ecx, ebx
call dword ptr [eax + 010h]
cmp eax, 02C6h
jne short loc_65b291
mov al, byte ptr [esi + 010h]
test al, al
je near ptr loc_65b2e6
mov ecx, dword ptr [esi + 018h]
test byte ptr [ecx], 8
je near ptr loc_65b2e6
mov eax, dword ptr [esi + 0Ch]
mov ecx, dword ptr [eax + 014h]
test ecx, ecx
je short loc_65b23d
lea eax, [ecx + 030h]
jmp short loc_65b240
loc_65b23d:
add eax, 4
loc_65b240:
push 1
push 1
push eax
mov ecx, offset gFireManager
call near ptr _ZN12CFireManager15FindNearestFireERK7CVectorbb
test eax, eax
jne short loc_65b268
push edi
push 02C7h
mov ecx, esi
call near ptr _ZNK26CTaskComplexDriveFireTruck13CreateSubTaskEiP4CPed
pop edi
pop esi
mov ebx, eax
pop ebx
ret 4
loc_65b268:
cmp eax, dword ptr [esi + 018h]
je short loc_65b2e6
mov edx, dword ptr [esi + 8]
mov dword ptr [esi + 018h], eax
add eax, 4
mov ecx, dword ptr [eax]
add edx, 024h
mov dword ptr [edx], ecx
mov ecx, dword ptr [eax + 4]
mov dword ptr [edx + 4], ecx
mov eax, dword ptr [eax + 8]
pop edi
mov dword ptr [edx + 8], eax
pop esi
mov eax, ebx
pop ebx
ret 4
loc_65b291:
mov ecx, dword ptr [esi + 8]
mov edx, dword ptr [ecx]
call dword ptr [edx + 010h]
cmp eax, 02C7h
jne short loc_65b2e6
mov al, byte ptr [esi + 010h]
test al, al
je short loc_65b2e6
mov eax, dword ptr [esi + 0Ch]
mov ecx, dword ptr [eax + 014h]
test ecx, ecx
je short loc_65b2b6
lea eax, [ecx + 030h]
jmp short loc_65b2b9
loc_65b2b6:
add eax, 4
loc_65b2b9:
push 1
push 1
push eax
mov ecx, offset gFireManager
call near ptr _ZN12CFireManager15FindNearestFireERK7CVectorbb
test eax, eax
je short loc_65b2e6
mov eax, dword ptr [esi]
push edi
mov ecx, esi
call dword ptr [eax + 024h]
pop edi
pop esi
mov ebx, eax
pop ebx
ret 4
loc_65b2dc:
mov edx, dword ptr [esi]
push edi
mov ecx, esi
call dword ptr [edx + 024h]
mov ebx, eax
loc_65b2e6:
pop edi
pop esi
mov eax, ebx
pop ebx
ret 4
db 090h,090h
.text ends
end
