.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _Z30RpAnimBlendClumpGetAssociationP7RpClumpj:near
extern _ZN28CTaskUtilityLineUpPedWithCarD2Ev:near
extern _ZN4CPed19SetPedPositionInCarEv:near
extern _ZNK12CTaskManager14FindTaskByTypeEii:near
extern _ZdlPv:near
extern sub_6513a0:near
extern unk_8d2e9c:byte
extern unk_8d2ecc:byte
public _ZN19CTaskSimpleCarDrive14SetPedPositionEP4CPed
public loc_63c7ac
public loc_63c7b0
public loc_63c7c0
public loc_63c7de
public loc_63c803
public loc_63c812
public loc_63c833
.text segment byte public use32 'CODE'
_ZN19CTaskSimpleCarDrive14SetPedPositionEP4CPed:
push ebx
mov ebx, dword ptr [esp + 8]
push esi
mov esi, ecx
test byte ptr [esi + 05Ch], 8
je short loc_63c7b0
mov eax, dword ptr [ebx + 047Ch]
push 02C5h
push 4
lea ecx, [eax + 4]
call near ptr _ZNK12CTaskManager14FindTaskByTypeEii
test eax, eax
je short loc_63c7ac
cmp eax, esi
je short loc_63c7ac
mov ecx, dword ptr [eax + 010h]
test ecx, ecx
je short loc_63c7ac
mov dword ptr [esi + 010h], ecx
mov dword ptr [eax + 010h], 0
loc_63c7ac:
and byte ptr [esi + 05Ch], 0F7h
loc_63c7b0:
mov eax, dword ptr [esi + 010h]
test eax, eax
je short loc_63c812
push edi
mov edi, offset unk_8d2e9c
db 08Dh,049h,00h ; lea ecx, [ecx]
loc_63c7c0:
mov eax, dword ptr [edi]
mov ecx, dword ptr [ebx + 018h]
push eax
push ecx
call near ptr _Z30RpAnimBlendClumpGetAssociationP7RpClumpj
add esp, 8
test eax, eax
jne short loc_63c7de
add edi, 4
cmp edi, offset unk_8d2ecc
jl short loc_63c7c0
loc_63c7de:
mov edx, dword ptr [esi + 8]
mov ecx, dword ptr [esi + 010h]
push eax
push edx
push ebx
call near ptr sub_6513a0
mov edi, dword ptr [esi + 010h]
test edi, edi
je short loc_63c803
mov ecx, edi
call near ptr _ZN28CTaskUtilityLineUpPedWithCarD2Ev
push edi
call near ptr _ZdlPv
add esp, 4
loc_63c803:
pop edi
mov dword ptr [esi + 010h], 0
pop esi
mov al, 1
pop ebx
ret 4
loc_63c812:
mov esi, dword ptr [esi + 8]
test esi, esi
je short loc_63c833
cmp dword ptr [ebx + 058Ch], esi
jne short loc_63c833
mov eax, dword ptr [ebx + 046Ch]
test ah, 1
je short loc_63c833
mov ecx, ebx
call near ptr _ZN4CPed19SetPedPositionInCarEv
loc_63c833:
pop esi
mov al, 1
pop ebx
ret 4
db 090h,090h,090h,090h,090h,090h
.text ends
end
