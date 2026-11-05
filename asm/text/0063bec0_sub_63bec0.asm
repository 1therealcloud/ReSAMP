.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN11CTaskSimpleC2Ev:near
extern _ZN20CTaskComplexLeaveCarC2EP8CVehicleiibb:near
extern _ZN5CTasknwEj:near
extern _ZTV15CTaskSimpleNone:byte
extern _eh_handler_63bec0:near
public sub_63bec0
public loc_63bef6
public loc_63bef8
public loc_63bf0a
public loc_63bf51
.text segment byte public use32 'CODE'
sub_63bec0:
mov eax, dword ptr fs:[0]
push -1
push offset _eh_handler_63bec0
push eax
mov dword ptr fs:[0], esp
push esi
mov esi, ecx
mov ecx, dword ptr [esp + 014h]
xor eax, eax
cmp ecx, 0C8h
je short loc_63bf51
cmp ecx, 02C0h
je short loc_63bf0a
cmp ecx, 0516h
jne short loc_63bef8
loc_63bef6:
xor eax, eax
loc_63bef8:
mov ecx, dword ptr [esp + 4]
mov dword ptr fs:[0], ecx
pop esi
add esp, 0Ch
ret 4
loc_63bf0a:
push 034h
call near ptr _ZN5CTasknwEj
add esp, 4
mov dword ptr [esp + 014h], eax
test eax, eax
mov dword ptr [esp + 0Ch], 0
je short loc_63bef6
mov edx, dword ptr [esi + 014h]
xor ecx, ecx
mov cl, byte ptr [esi + 018h]
push 0
push ecx
mov ecx, dword ptr [esi + 010h]
push edx
mov edx, dword ptr [esi + 0Ch]
push ecx
push edx
mov ecx, eax
call near ptr _ZN20CTaskComplexLeaveCarC2EP8CVehicleiibb
mov ecx, dword ptr [esp + 4]
mov dword ptr fs:[0], ecx
pop esi
add esp, 0Ch
ret 4
loc_63bf51:
push 8
call near ptr _ZN5CTasknwEj
mov esi, eax
add esp, 4
mov dword ptr [esp + 014h], esi
test esi, esi
mov dword ptr [esp + 0Ch], 1
je short loc_63bef6
mov ecx, esi
call near ptr _ZN11CTaskSimpleC2Ev
mov ecx, dword ptr [esp + 4]
mov dword ptr [esi], offset _ZTV15CTaskSimpleNone
mov eax, esi
mov dword ptr fs:[0], ecx
pop esi
add esp, 0Ch
ret 4
db 090h,090h
.text ends
end
