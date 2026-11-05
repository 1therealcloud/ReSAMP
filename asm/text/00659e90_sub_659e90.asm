.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern CTaskSimpleMoveAchieveHeading__ctor:near
extern CTask_86F4C8__constructor:near
extern _ZN11CTaskSimpleC2Ev:near
extern _ZN5CTasknwEj:near
extern _ZTV15CTaskSimpleNone:byte
extern _eh_handler_659e90:near
extern sub_658af0:near
extern unk_86fc7c:byte
extern unk_86fc80:byte
public sub_659e90
public loc_659f0f
public loc_659f46
public loc_659f9c
public loc_659fa4
public loc_659fa6
.text segment byte public use32 'CODE'
sub_659e90:
mov eax, dword ptr fs:[0]
push -1
push offset _eh_handler_659e90
push eax
mov dword ptr fs:[0], esp
push esi
mov esi, ecx
mov ecx, dword ptr [esp + 014h]
xor eax, eax
cmp ecx, 0386h
jg near ptr loc_659f9c
je near ptr loc_659f46
sub ecx, 066h
je short loc_659f0f
sub ecx, 062h
jne near ptr loc_659fa6
push 8
call near ptr _ZN5CTasknwEj
mov esi, eax
add esp, 4
mov dword ptr [esp + 014h], esi
test esi, esi
mov dword ptr [esp + 0Ch], 2
je near ptr loc_659fa4
mov ecx, esi
call near ptr _ZN11CTaskSimpleC2Ev
mov dword ptr [esi], offset _ZTV15CTaskSimpleNone
mov eax, esi
mov ecx, dword ptr [esp + 4]
mov dword ptr fs:[0], ecx
pop esi
add esp, 0Ch
ret 8
loc_659f0f:
push 018h
call near ptr _ZN5CTasknwEj
add esp, 4
mov dword ptr [esp + 014h], eax
test eax, eax
mov dword ptr [esp + 0Ch], 1
je short loc_659fa4
mov ecx, dword ptr [esi + 0Ch]
push ecx
mov ecx, eax
call near ptr CTask_86F4C8__constructor
mov ecx, dword ptr [esp + 4]
mov dword ptr fs:[0], ecx
pop esi
add esp, 0Ch
ret 8
loc_659f46:
mov edx, dword ptr [esp + 018h]
push edx
mov ecx, esi
call near ptr sub_658af0
fstp dword ptr [esp + 014h]
push 018h
call near ptr _ZN5CTasknwEj
add esp, 4
mov dword ptr [esp + 018h], eax
test eax, eax
mov dword ptr [esp + 0Ch], 0
je short loc_659fa4
mov ecx, dword ptr ds:[unk_86fc80]
mov edx, dword ptr ds:[unk_86fc7c]
push ecx
mov ecx, dword ptr [esp + 018h]
push edx
push ecx
mov ecx, eax
call near ptr CTaskSimpleMoveAchieveHeading__ctor
mov ecx, dword ptr [esp + 4]
mov dword ptr fs:[0], ecx
pop esi
add esp, 0Ch
ret 8
loc_659f9c:
cmp ecx, 0516h
jne short loc_659fa6
loc_659fa4:
xor eax, eax
loc_659fa6:
mov ecx, dword ptr [esp + 4]
mov dword ptr fs:[0], ecx
pop esi
add esp, 0Ch
ret 8
db 090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
