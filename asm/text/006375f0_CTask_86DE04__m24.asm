.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN11CEventGroup3AddER6CEventb:near
extern _ZN4CPed11SetPedStateE9ePedState:near
extern _ZN6CTimer22m_snTimeInMillisecondsE:byte
extern _ZNK8CVehicle20GetVehicleAppearanceEv:near
extern dummy_4B8CA0:near
extern dummy_62FD00:near
extern sub_62fd50:near
public CTask_86DE04__m24
public loc_637672
public loc_637692
public loc_6376c8
public loc_6376f1
public loc_6376f2
public loc_637744
public loc_637794
.text segment byte public use32 'CODE'
CTask_86DE04__m24:
sub esp, 8
push ebx
push ebp
push edi
mov edi, dword ptr [esp + 018h]
mov ebx, ecx
push 036h
mov ecx, edi
mov dword ptr [esp + 014h], ebx
call near ptr _ZN4CPed11SetPedStateE9ePedState
mov eax, dword ptr [edi + 047Ch]
lea ecx, [eax + 038h]
call near ptr dummy_4B8CA0
mov ebp, eax
test ebp, ebp
je near ptr loc_6376f2
mov eax, dword ptr [ebp]
mov ecx, ebp
call dword ptr [eax + 4]
cmp eax, 9
jne near ptr loc_6376f2
mov ecx, dword ptr [edi + 058Ch]
push esi
mov esi, dword ptr [ecx + 0460h]
test esi, esi
je short loc_637672
cmp esi, edi
je short loc_637672
mov edx, dword ptr [ebp]
mov ecx, ebp
call dword ptr [edx + 010h]
mov ebx, eax
mov byte ptr [ebx + 0Ch], 0
mov ecx, dword ptr [esi + 047Ch]
push 0
push ebx
add ecx, 068h
call near ptr _ZN11CEventGroup3AddER6CEventb
mov eax, dword ptr [ebx]
push 1
mov ecx, ebx
call dword ptr [eax]
mov ebx, dword ptr [esp + 014h]
loc_637672:
mov eax, dword ptr [edi + 058Ch]
mov cl, byte ptr [eax + 0488h]
test cl, cl
mov dword ptr [esp + 010h], 0
jbe short loc_6376f1
mov dword ptr [esp + 01Ch], 0464h
loc_637692:
mov ecx, dword ptr [esp + 01Ch]
mov ebx, dword ptr [ecx + eax*1]
test ebx, ebx
je short loc_6376c8
cmp ebx, edi
je short loc_6376c8
mov edx, dword ptr [ebp]
mov ecx, ebp
call dword ptr [edx + 010h]
mov esi, eax
mov byte ptr [esi + 0Ch], 0
mov ecx, dword ptr [ebx + 047Ch]
push 0
push esi
add ecx, 068h
call near ptr _ZN11CEventGroup3AddER6CEventb
mov eax, dword ptr [esi]
push 1
mov ecx, esi
call dword ptr [eax]
loc_6376c8:
mov eax, dword ptr [edi + 058Ch]
mov ecx, dword ptr [esp + 010h]
mov ebx, dword ptr [esp + 01Ch]
movzx edx, byte ptr [eax + 0488h]
inc ecx
add ebx, 4
cmp ecx, edx
mov dword ptr [esp + 010h], ecx
mov dword ptr [esp + 01Ch], ebx
jl short loc_637692
mov ebx, dword ptr [esp + 014h]
loc_6376f1:
pop esi
loc_6376f2:
mov al, byte ptr [edi + 0478h]
test al, al
js near ptr loc_637794
cmp dword ptr [ebx + 0Ch], 033h
je near ptr loc_637794
mov ecx, dword ptr [edi + 058Ch]
mov eax, dword ptr [ecx + 0594h]
cmp eax, 4
je short loc_637794
cmp eax, 3
je short loc_637794
mov eax, dword ptr [ecx]
push 0
call dword ptr [eax + 0E4h]
test al, al
je short loc_637744
push edi
push 02C1h
mov ecx, ebx
call near ptr sub_62fd50
pop edi
pop ebp
pop ebx
add esp, 8
ret 4
loc_637744:
mov ecx, dword ptr [edi + 058Ch]
call near ptr _ZNK8CVehicle20GetVehicleAppearanceEv
cmp eax, 1
jne short loc_637794
mov eax, dword ptr [edi + 058Ch]
cmp dword ptr [eax + 0460h], edi
jne short loc_637794
push eax
mov ecx, ebx
call near ptr dummy_62FD00
mov ecx, dword ptr ds:[_ZN6CTimer22m_snTimeInMillisecondsE]
push edi
mov dword ptr [ebx + 010h], ecx
push 02C5h
mov ecx, ebx
mov dword ptr [ebx + 014h], 07D0h
mov byte ptr [ebx + 018h], 1
call near ptr sub_62fd50
pop edi
pop ebp
pop ebx
add esp, 8
ret 4
loc_637794:
push edi
push 0D6h
mov ecx, ebx
call near ptr sub_62fd50
pop edi
pop ebp
pop ebx
add esp, 8
ret 4
db 090h,090h,090h,090h,090h,090h
.text ends
end
