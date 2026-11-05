.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN28CTaskUtilityLineUpPedWithCarC2ERK7CVectoriii:near
extern _Znwj:near
extern _eh_handler_63bae0:near
public sub_63bae0
public loc_63bb43
public loc_63bb45
.text segment byte public use32 'CODE'
sub_63bae0:
push -1
push offset _eh_handler_63bae0
mov eax, dword ptr fs:[0]
push eax
mov dword ptr fs:[0], esp
sub esp, 010h
push esi
push 01Ch
mov esi, ecx
mov dword ptr [esp + 0Ch], 0
mov dword ptr [esp + 010h], 0
mov dword ptr [esp + 014h], 0
call near ptr _Znwj
add esp, 4
mov dword ptr [esp + 4], eax
test eax, eax
mov dword ptr [esp + 01Ch], 0
je short loc_63bb43
mov ecx, dword ptr [esi + 010h]
push ecx
push 0
push 0
lea edx, [esp + 014h]
push edx
mov ecx, eax
call near ptr _ZN28CTaskUtilityLineUpPedWithCarC2ERK7CVectoriii
jmp short loc_63bb45
loc_63bb43:
xor eax, eax
loc_63bb45:
mov ecx, dword ptr [esp + 014h]
mov dword ptr [esi + 01Ch], eax
pop esi
mov dword ptr fs:[0], ecx
add esp, 01Ch
ret 4
db 090h,090h,090h,090h,090h,090h
.text ends
end
