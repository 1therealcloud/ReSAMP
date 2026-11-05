.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern CTask_86DDE0__constructor:near
extern _ZN19CTaskSimpleCarDriveC2EP8CVehicleP28CTaskUtilityLineUpPedWithCarb:near
extern _ZN26CTaskComplexLeaveCarAndDieC2Ev:near
extern _ZN5CTasknwEj:near
extern _ZNK8CVehicle8IsDriverEPK4CPed:near
extern _eh_handler_62fd50:near
public sub_62fd50
public loc_62fdd6
public loc_62fe27
public loc_62fe5e
public loc_62fe9f
public loc_62fea7
public loc_62fea9
.text segment byte public use32 'CODE'
sub_62fd50:
mov eax, dword ptr fs:[0]
mov ecx, dword ptr [esp + 4]
push -1
push offset _eh_handler_62fd50
push eax
xor eax, eax
cmp ecx, 02C5h
mov dword ptr fs:[0], esp
jg near ptr loc_62fe9f
je near ptr loc_62fe5e
cmp ecx, 0D6h
je short loc_62fdd6
cmp ecx, 02C1h
jne near ptr loc_62fea9
push 034h
call near ptr _ZN5CTasknwEj
add esp, 4
mov dword ptr [esp + 010h], eax
test eax, eax
mov dword ptr [esp + 8], 1
je near ptr loc_62fea7
mov ecx, dword ptr [esp + 014h]
mov edx, dword ptr [ecx + 058Ch]
push 0
push 0
push edx
mov ecx, eax
call near ptr _ZN26CTaskComplexLeaveCarAndDieC2Ev
db 08Bh,04Ch,024h,00h ; mov ecx, dword ptr [esp]
mov dword ptr fs:[0], ecx
add esp, 0Ch
ret 8
loc_62fdd6:
mov eax, dword ptr [esp + 014h]
mov ecx, dword ptr [eax + 058Ch]
push eax
call near ptr _ZNK8CVehicle8IsDriverEPK4CPed
test al, al
push 028h
je short loc_62fe27
call near ptr _ZN5CTasknwEj
add esp, 4
mov dword ptr [esp + 014h], eax
test eax, eax
mov dword ptr [esp + 8], 2
je near ptr loc_62fea7
push 0BBh
push 0
mov ecx, eax
call near ptr CTask_86DDE0__constructor
db 08Bh,04Ch,024h,00h ; mov ecx, dword ptr [esp]
mov dword ptr fs:[0], ecx
add esp, 0Ch
ret 8
loc_62fe27:
call near ptr _ZN5CTasknwEj
add esp, 4
mov dword ptr [esp + 014h], eax
test eax, eax
mov dword ptr [esp + 8], 3
je short loc_62fea7
push 0BCh
push 0
mov ecx, eax
call near ptr CTask_86DDE0__constructor
db 08Bh,04Ch,024h,00h ; mov ecx, dword ptr [esp]
mov dword ptr fs:[0], ecx
add esp, 0Ch
ret 8
loc_62fe5e:
push 060h
call near ptr _ZN5CTasknwEj
add esp, 4
mov dword ptr [esp + 010h], eax
test eax, eax
mov dword ptr [esp + 8], 0
je short loc_62fea7
mov ecx, dword ptr [esp + 014h]
mov edx, dword ptr [ecx + 058Ch]
push 0
push 0
push edx
mov ecx, eax
call near ptr _ZN19CTaskSimpleCarDriveC2EP8CVehicleP28CTaskUtilityLineUpPedWithCarb
db 08Bh,04Ch,024h,00h ; mov ecx, dword ptr [esp]
mov dword ptr fs:[0], ecx
add esp, 0Ch
ret 8
loc_62fe9f:
cmp ecx, 0516h
jne short loc_62fea9
loc_62fea7:
xor eax, eax
loc_62fea9:
db 08Bh,04Ch,024h,00h ; mov ecx, dword ptr [esp]
mov dword ptr fs:[0], ecx
add esp, 0Ch
ret 8
db 090h,090h,090h,090h,090h,090h
.text ends
end
