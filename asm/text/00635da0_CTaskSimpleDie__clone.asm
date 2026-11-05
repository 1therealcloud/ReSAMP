.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern CTaskSimpleDie__ctor:near
extern CTaskSimpleDie__ctor_1:near
extern _ZN5CTasknwEj:near
extern _eh_handler_635da0:near
public CTaskSimpleDie__clone
public loc_635e01
public loc_635e40
.text segment byte public use32 'CODE'
CTaskSimpleDie__clone:
push -1
push offset _eh_handler_635da0
mov eax, dword ptr fs:[0]
push eax
mov dword ptr fs:[0], esp
push ecx
push esi
mov esi, ecx
mov eax, dword ptr [esi + 010h]
test eax, eax
push 028h
je short loc_635e01
call near ptr _ZN5CTasknwEj
add esp, 4
mov dword ptr [esp + 4], eax
test eax, eax
mov dword ptr [esp + 010h], 0
je short loc_635e40
mov ecx, dword ptr [esi + 01Ch]
mov edx, dword ptr [esi + 018h]
push ecx
mov ecx, dword ptr [esi + 014h]
push edx
mov edx, dword ptr [esi + 010h]
push ecx
push edx
mov ecx, eax
call near ptr CTaskSimpleDie__ctor_1
pop esi
mov ecx, dword ptr [esp + 4]
mov dword ptr fs:[0], ecx
add esp, 010h
ret
loc_635e01:
call near ptr _ZN5CTasknwEj
add esp, 4
mov dword ptr [esp + 4], eax
test eax, eax
mov dword ptr [esp + 010h], 1
je short loc_635e40
mov ecx, dword ptr [esi + 01Ch]
mov edx, dword ptr [esi + 018h]
push ecx
mov ecx, dword ptr [esi + 0Ch]
push edx
mov edx, dword ptr [esi + 8]
push ecx
push edx
mov ecx, eax
call near ptr CTaskSimpleDie__ctor
pop esi
mov ecx, dword ptr [esp + 4]
mov dword ptr fs:[0], ecx
add esp, 010h
ret
loc_635e40:
mov ecx, dword ptr [esp + 8]
xor eax, eax
pop esi
mov dword ptr fs:[0], ecx
add esp, 010h
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
