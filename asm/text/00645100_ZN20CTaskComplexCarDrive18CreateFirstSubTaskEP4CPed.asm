.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN19CUpsideDownCarCheck15IsCarUpsideDownEPK8CVehicle:near
extern _ZN7CEntity17RegisterReferenceEPPS_:near
extern _ZNK20CTaskComplexCarDrive13CreateSubTaskEiP4CPed:near
public _ZN20CTaskComplexCarDrive18CreateFirstSubTaskEP4CPed
public loc_64514d
public loc_645150
public loc_645170
public loc_6451a1
public loc_6451b6
public loc_6451de
public loc_6451f3
public loc_645224
public loc_645232
.text segment byte public use32 'CODE'
_ZN20CTaskComplexCarDrive18CreateFirstSubTaskEP4CPed:
sub esp, 030h
push ebx
mov ebx, dword ptr [esp + 038h]
push esi
mov esi, ecx
mov ecx, dword ptr [esi + 0Ch]
lea eax, [esi + 0Ch]
push edi
xor edi, edi
test ecx, ecx
jne short loc_645170
mov ecx, dword ptr [ebx + 058Ch]
test ecx, ecx
je short loc_64514d
mov edx, dword ptr [ebx + 046Ch]
test dh, 1
je short loc_64514d
push eax
mov dword ptr [eax], ecx
call near ptr _ZN7CEntity17RegisterReferenceEPPS_
push ebx
push 02C5h
mov ecx, esi
call near ptr _ZNK20CTaskComplexCarDrive13CreateSubTaskEiP4CPed
mov edi, eax
pop edi
pop esi
pop ebx
add esp, 030h
ret 4
loc_64514d:
mov al, byte ptr [esi + 01Ch]
loc_645150:
test al, al
je near ptr loc_645232
push ebx
push 02CDh
mov ecx, esi
call near ptr _ZNK20CTaskComplexCarDrive13CreateSubTaskEiP4CPed
mov edi, eax
pop edi
pop esi
pop ebx
add esp, 030h
ret 4
loc_645170:
mov eax, dword ptr [ebx + 058Ch]
test eax, eax
je short loc_6451b6
mov edx, dword ptr [ebx + 046Ch]
test dh, 1
je short loc_6451b6
cmp eax, ecx
push ebx
mov ecx, esi
jne short loc_6451a1
push 02C5h
call near ptr _ZNK20CTaskComplexCarDrive13CreateSubTaskEiP4CPed
mov edi, eax
pop edi
pop esi
pop ebx
add esp, 030h
ret 4
loc_6451a1:
push 02CAh
call near ptr _ZNK20CTaskComplexCarDrive13CreateSubTaskEiP4CPed
mov edi, eax
pop edi
pop esi
pop ebx
add esp, 030h
ret 4
loc_6451b6:
cmp dword ptr [ecx + 0590h], 9
jne short loc_6451f3
mov al, byte ptr [esi + 01Ch]
test al, al
mov ecx, esi
push ebx
je short loc_6451de
push 02BDh
call near ptr _ZNK20CTaskComplexCarDrive13CreateSubTaskEiP4CPed
mov edi, eax
pop edi
pop esi
pop ebx
add esp, 030h
ret 4
loc_6451de:
push 02BCh
call near ptr _ZNK20CTaskComplexCarDrive13CreateSubTaskEiP4CPed
mov edi, eax
pop edi
pop esi
pop ebx
add esp, 030h
ret 4
loc_6451f3:
push ecx
lea ecx, [esp + 010h]
call near ptr _ZN19CUpsideDownCarCheck15IsCarUpsideDownEPK8CVehicle
test al, al
mov al, byte ptr [esi + 01Ch]
jne near ptr loc_645150
test al, al
push ebx
je short loc_645224
push 02BDh
mov ecx, esi
call near ptr _ZNK20CTaskComplexCarDrive13CreateSubTaskEiP4CPed
mov edi, eax
pop edi
pop esi
pop ebx
add esp, 030h
ret 4
loc_645224:
push 02BCh
mov ecx, esi
call near ptr _ZNK20CTaskComplexCarDrive13CreateSubTaskEiP4CPed
mov edi, eax
loc_645232:
mov eax, edi
pop edi
pop esi
pop ebx
add esp, 030h
ret 4
db 090h,090h,090h
.text ends
end
