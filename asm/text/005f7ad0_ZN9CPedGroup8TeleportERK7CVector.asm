.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern CCarEnterExit__ComputeTargetDoorToExit:near
extern _ZN23CTaskSimpleCarSetPedOut10ProcessPedEP4CPed:near
extern _ZN23CTaskSimpleCarSetPedOutC2EP8CVehicleib:near
extern _ZN23CTaskSimpleCarSetPedOutD2Ev:near
extern _ZNK4CPed7IsAliveEv:near
extern _eh_handler_5f7ad0:near
extern sub_5e13c0:near
extern unk_c196e8:byte
public _ZN9CPedGroup8TeleportERK7CVector
public loc_5f7b22
public loc_5f7b3c
public loc_5f7b57
public loc_5f7bc7
public loc_5f7bcd
public loc_5f7be0
public loc_5f7c80
public loc_5f7c91
public loc_5f7c9b
public loc_5f7ca8
.text segment byte public use32 'CODE'
_ZN9CPedGroup8TeleportERK7CVector:
push -1
mov eax, dword ptr fs:[0]
push offset _eh_handler_5f7ad0
push eax
mov dword ptr fs:[0], esp
sub esp, 020h
push ebx
push ebp
push esi
mov ebx, ecx
mov esi, dword ptr [ebx + 028h]
test esi, esi
push edi
je short loc_5f7b22
mov ecx, esi
call near ptr _ZNK4CPed7IsAliveEv
test al, al
je short loc_5f7b22
mov ecx, dword ptr [esp + 040h]
mov edi, dword ptr [ecx]
mov eax, dword ptr [esi]
push 0
sub esp, 0Ch
mov edx, esp
mov dword ptr [edx], edi
mov edi, dword ptr [ecx + 4]
mov ecx, dword ptr [ecx + 8]
mov dword ptr [edx + 4], edi
mov dword ptr [edx + 8], ecx
mov ecx, esi
call dword ptr [eax + 038h]
loc_5f7b22:
mov eax, dword ptr [ebx + 034h]
test eax, eax
je short loc_5f7b3c
mov eax, dword ptr [eax + 010h]
mov edx, dword ptr [eax]
mov ecx, eax
call dword ptr [edx + 4]
cmp eax, 04Dh
je near ptr loc_5f7ca8
loc_5f7b3c:
test esi, esi
je near ptr loc_5f7bcd
mov eax, dword ptr [esi + 046Ch]
test ah, 1
jne short loc_5f7bcd
lea edi, [ebx + 0Ch]
mov ebp, 7
loc_5f7b57:
mov esi, dword ptr [edi]
test esi, esi
je short loc_5f7bc7
mov eax, dword ptr [esi + 046Ch]
test ah, 1
je short loc_5f7bc7
cmp byte ptr [esi + 0484h], 2
je short loc_5f7bc7
mov ecx, esi
call near ptr _ZNK4CPed7IsAliveEv
test al, al
je short loc_5f7bc7
mov eax, dword ptr [esi + 058Ch]
push 0
push esi
push eax
call near ptr CCarEnterExit__ComputeTargetDoorToExit
mov ecx, dword ptr [esi + 058Ch]
add esp, 8
push eax
push ecx
lea ecx, [esp + 024h]
call near ptr _ZN23CTaskSimpleCarSetPedOutC2EP8CVehicleib
push esi
lea ecx, [esp + 01Ch]
mov dword ptr [esp + 03Ch], 0
mov byte ptr [esp + 02Dh], 1
call near ptr _ZN23CTaskSimpleCarSetPedOut10ProcessPedEP4CPed
lea ecx, [esp + 018h]
mov dword ptr [esp + 038h], 0FFFFFFFFh
call near ptr _ZN23CTaskSimpleCarSetPedOutD2Ev
loc_5f7bc7:
add edi, 4
dec ebp
jne short loc_5f7b57
loc_5f7bcd:
mov edi, offset unk_c196e8
add ebx, 0Ch
mov ebp, 7
db 08Dh,09Bh,00h,00h,00h,00h ; lea ebx, [ebx]
loc_5f7be0:
mov esi, dword ptr [ebx]
test esi, esi
je near ptr loc_5f7c9b
mov ecx, esi
call near ptr _ZNK4CPed7IsAliveEv
test al, al
je near ptr loc_5f7c9b
mov edx, dword ptr [edi]
mov ecx, dword ptr [esp + 040h]
mov eax, dword ptr [edi + 4]
mov dword ptr [esp + 010h], edx
mov edx, dword ptr [ecx]
mov dword ptr [esp + 018h], edx
fld dword ptr [esp + 018h]
fadd dword ptr [esp + 010h]
mov dword ptr [esp + 014h], eax
mov eax, dword ptr [ecx + 4]
mov ecx, dword ptr [ecx + 8]
mov edx, ecx
fstp dword ptr [esp + 018h]
mov dword ptr [esp + 01Ch], eax
fld dword ptr [esp + 01Ch]
fadd dword ptr [esp + 014h]
mov eax, dword ptr [esi]
mov dword ptr [esp + 020h], ecx
push 0
mov dword ptr [esp + 024h], edx
fstp dword ptr [esp + 020h]
mov edx, dword ptr [esp + 01Ch]
sub esp, 0Ch
mov ecx, esp
mov dword ptr [ecx], edx
mov edx, dword ptr [esp + 02Ch]
mov dword ptr [ecx + 4], edx
mov edx, dword ptr [esp + 030h]
mov dword ptr [ecx + 8], edx
mov ecx, esi
call dword ptr [eax + 038h]
mov ecx, esi
call near ptr sub_5e13c0
mov eax, dword ptr [esi + 047Ch]
mov ecx, dword ptr [eax + 4]
test ecx, ecx
jne short loc_5f7c80
mov ecx, dword ptr [eax + 8]
test ecx, ecx
jne short loc_5f7c80
mov ecx, dword ptr [eax + 0Ch]
test ecx, ecx
je short loc_5f7c9b
loc_5f7c80:
mov ecx, dword ptr [eax + 4]
test ecx, ecx
jne short loc_5f7c91
mov ecx, dword ptr [eax + 8]
test ecx, ecx
jne short loc_5f7c91
mov ecx, dword ptr [eax + 0Ch]
loc_5f7c91:
mov eax, dword ptr [ecx]
push 0
push 0
push esi
call dword ptr [eax + 018h]
loc_5f7c9b:
add ebx, 4
add edi, 8
dec ebp
jne near ptr loc_5f7be0
loc_5f7ca8:
mov ecx, dword ptr [esp + 030h]
pop edi
pop esi
pop ebp
mov dword ptr fs:[0], ecx
pop ebx
add esp, 02Ch
ret 4
db 090h,090h,090h
.text ends
end
