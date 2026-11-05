.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern CTaskComplexExtinguishFires__ctor:near
extern _ZN5CTasknwEj:near
extern _eh_handler_4bbfb0:near
public sub_4bbfb0
public loc_4bc014
public loc_4bc02b
public loc_4bc032
.text segment byte public use32 'CODE'
sub_4bbfb0:
mov eax, dword ptr fs:[0]
push -1
push offset _eh_handler_4bbfb0
push eax
mov eax, dword ptr [esp + 010h]
mov dword ptr fs:[0], esp
movsx eax, word ptr [eax + 0Eh]
cmp eax, 0C8h
push esi
mov esi, ecx
je short loc_4bc02b
cmp eax, 025Ch
jne short loc_4bc032
push 010h
call near ptr _ZN5CTasknwEj
add esp, 4
mov dword ptr [esp + 014h], eax
test eax, eax
mov dword ptr [esp + 0Ch], 0
je short loc_4bc014
mov ecx, eax
call near ptr CTaskComplexExtinguishFires__ctor
mov dword ptr [esi + 024h], eax
mov ecx, dword ptr [esp + 4]
mov dword ptr fs:[0], ecx
pop esi
add esp, 0Ch
ret 0Ch
loc_4bc014:
xor eax, eax
mov dword ptr [esi + 024h], eax
mov ecx, dword ptr [esp + 4]
mov dword ptr fs:[0], ecx
pop esi
add esp, 0Ch
ret 0Ch
loc_4bc02b:
mov dword ptr [esi + 024h], 0
loc_4bc032:
mov ecx, dword ptr [esp + 4]
mov dword ptr fs:[0], ecx
pop esi
add esp, 0Ch
ret 0Ch
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
