.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern CTask_870CF0__constructor:near
extern _ZN5CTasknwEj:near
extern _eh_handler_696030:near
extern unk_870d1c:byte
public CTask_870CF0__clone
public loc_69607c
public loc_69607e
.text segment byte public use32 'CODE'
CTask_870CF0__clone:
push -1
push offset _eh_handler_696030
mov eax, dword ptr fs:[0]
push eax
mov dword ptr fs:[0], esp
push ecx
push esi
push 034h
mov esi, ecx
call near ptr _ZN5CTasknwEj
add esp, 4
mov dword ptr [esp + 4], eax
test eax, eax
mov dword ptr [esp + 010h], 0
je short loc_69607c
mov ecx, dword ptr ds:[unk_870d1c]
mov edx, dword ptr [esi + 0Ch]
push ecx
push 03E8h
push edx
mov ecx, eax
call near ptr CTask_870CF0__constructor
jmp short loc_69607e
loc_69607c:
xor eax, eax
loc_69607e:
add esi, 028h
mov edx, dword ptr [esi]
lea ecx, [eax + 028h]
mov dword ptr [ecx], edx
mov edx, dword ptr [esi + 4]
mov dword ptr [ecx + 4], edx
mov edx, dword ptr [esi + 8]
mov dword ptr [ecx + 8], edx
mov ecx, dword ptr [esp + 8]
pop esi
mov dword ptr fs:[0], ecx
add esp, 010h
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
