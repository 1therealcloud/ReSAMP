.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern CheckTaskGoToPOINT:near
extern _ZN10CColSphere3SetEfRK7CVectorhhh:near
extern _ZNK12CTaskManager21GetSimplestActiveTaskEv:near
extern _ZNK4CPed7IsAliveEv:near
extern sub_4100e0:near
public CEventPotentialWalkIntoFire__m14
public loc_4b68ac
public loc_4b68b6
public loc_4b6901
public loc_4b6904
public loc_4b6927
.text segment byte public use32 'CODE'
CEventPotentialWalkIntoFire__m14:
sub esp, 02Ch
push ebx
push edi
mov edi, dword ptr [esp + 038h]
mov ebx, ecx
mov ecx, edi
call near ptr _ZNK4CPed7IsAliveEv
test al, al
je short loc_4b68ac
cmp dword ptr [ebx + 028h], 1
jne short loc_4b68b6
loc_4b68ac:
pop edi
xor al, al
pop ebx
add esp, 02Ch
ret 4
loc_4b68b6:
mov eax, dword ptr [edi + 047Ch]
push esi
lea ecx, [eax + 4]
call near ptr _ZNK12CTaskManager21GetSimplestActiveTaskEv
mov esi, eax
test esi, esi
je short loc_4b6927
push esi
call near ptr CheckTaskGoToPOINT
add esp, 4
test al, al
je short loc_4b6927
mov ecx, dword ptr [ebx + 024h]
push 0FFh
push 0
push 0
lea eax, [ebx + 014h]
push eax
push ecx
lea ecx, [esp + 038h]
add esi, 0Ch
call near ptr _ZN10CColSphere3SetEfRK7CVectorhhh
mov eax, dword ptr [edi + 014h]
test eax, eax
je short loc_4b6901
add eax, 030h
jmp short loc_4b6904
loc_4b6901:
lea eax, [edi + 4]
loc_4b6904:
lea edx, [esp + 0Ch]
push edx
lea ecx, [esp + 01Ch]
push ecx
push esi
push eax
lea ecx, [esp + 034h]
call near ptr sub_4100e0
pop esi
test al, al
pop edi
setne al
pop ebx
add esp, 02Ch
ret 4
loc_4b6927:
pop esi
pop edi
xor al, al
pop ebx
add esp, 02Ch
ret 4
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
