.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern CVector__MagnitudeSqr:near
extern CVector__Sub:near
extern _Z13FindPlayerPedi:near
extern _ZN19CTaskSimpleCarDrive17ProcessArmBoppingEP4CPedhf:near
extern _ZNK12CTaskManager20FindActiveTaskByTypeEi:near
extern sub_63c900:near
extern sub_6428c0:near
extern unk_b6f02c:byte
extern unk_b6f03c:byte
public _ZN19CTaskSimpleCarDrive14ProcessBoppingEP4CPedh
public loc_642efd
public loc_642f0e
public loc_642f1a
public loc_642f1d
public loc_642f6c
.text segment byte public use32 'CODE'
_ZN19CTaskSimpleCarDrive14ProcessBoppingEP4CPedh:
sub esp, 0Ch
push esi
mov esi, dword ptr [esp + 014h]
push edi
push 0
mov edi, ecx
call near ptr _Z13FindPlayerPedi
mov ecx, dword ptr [esi + 058Ch]
mov edx, dword ptr [ecx + 0460h]
add esp, 4
cmp edx, eax
je near ptr loc_642f6c
cmp dword ptr [esi + 0598h], 6
je near ptr loc_642f6c
mov eax, dword ptr [esi + 047Ch]
push 0338h
lea ecx, [eax + 4]
call near ptr _ZNK12CTaskManager20FindActiveTaskByTypeEi
test eax, eax
jne near ptr loc_642f6c
mov eax, dword ptr [esi + 058Ch]
mov ecx, dword ptr [eax + 0590h]
test ecx, ecx
jne near ptr loc_642f6c
mov edx, dword ptr [eax + 0594h]
mov ecx, 2
cmp edx, ecx
je near ptr loc_642f6c
cmp byte ptr [esi + 0484h], cl
je short loc_642f6c
cmp dword ptr [edi + 020h], -1
je short loc_642efd
mov ecx, edi
call near ptr sub_63c900
loc_642efd:
mov eax, dword ptr ds:[unk_b6f03c]
test eax, eax
lea ecx, [eax + 030h]
jne short loc_642f0e
mov ecx, offset unk_b6f02c
loc_642f0e:
mov eax, dword ptr [esi + 014h]
test eax, eax
je short loc_642f1a
add eax, 030h
jmp short loc_642f1d
loc_642f1a:
lea eax, [esi + 4]
loc_642f1d:
push ebx
push ebp
push ecx
push eax
lea edx, [esp + 018h]
push edx
call near ptr CVector__Sub
add esp, 0Ch
lea ecx, [esp + 010h]
call near ptr CVector__MagnitudeSqr
fstp dword ptr [esp + 020h]
mov ebx, dword ptr [esp + 020h]
mov ebp, dword ptr [esp + 024h]
push ebx
push ebp
push esi
mov ecx, edi
call near ptr sub_6428c0
push ebx
push ebp
push esi
mov ecx, edi
call near ptr _ZN19CTaskSimpleCarDrive17ProcessArmBoppingEP4CPedhf
mov ecx, dword ptr [edi + 020h]
or eax, 0FFFFFFFFh
cmp ecx, eax
pop ebp
pop ebx
je short loc_642f6c
test byte ptr [edi + 05Ch], 3
jne short loc_642f6c
mov dword ptr [edi + 020h], eax
loc_642f6c:
pop edi
pop esi
add esp, 0Ch
ret 8
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
