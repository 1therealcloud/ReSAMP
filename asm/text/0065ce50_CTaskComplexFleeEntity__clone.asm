.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern CTaskComplexFleeEntity__ctor:near
extern _ZN5CTasknwEj:near
extern _eh_handler_65ce50:near
public CTaskComplexFleeEntity__clone
public loc_65ceb4
.text segment byte public use32 'CODE'
CTaskComplexFleeEntity__clone:
push -1
push offset _eh_handler_65ce50
mov eax, dword ptr fs:[0]
push eax
mov dword ptr fs:[0], esp
push ecx
push esi
push 03Ch
mov esi, ecx
call near ptr _ZN5CTasknwEj
add esp, 4
mov dword ptr [esp + 4], eax
test eax, eax
mov dword ptr [esp + 010h], 0
je short loc_65ceb4
mov ecx, dword ptr [esi + 038h]
mov edx, dword ptr [esi + 034h]
push ecx
mov ecx, dword ptr [esi + 01Ch]
push edx
mov edx, dword ptr [esi + 02Ch]
push ecx
xor ecx, ecx
mov cl, byte ptr [esi + 030h]
push edx
mov edx, dword ptr [esi + 0Ch]
push ecx
push edx
mov ecx, eax
call near ptr CTaskComplexFleeEntity__ctor
pop esi
mov ecx, dword ptr [esp + 4]
mov dword ptr fs:[0], ecx
add esp, 010h
ret
loc_65ceb4:
mov ecx, dword ptr [esp + 8]
xor eax, eax
pop esi
mov dword ptr fs:[0], ecx
add esp, 010h
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
