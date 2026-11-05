.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern CTaskComplexMoveGoToPointAndStandStill__ctor:near
extern _ZN5CTasknwEj:near
extern _eh_handler_65a720:near
extern sub_659990:near
extern unk_86fc88:byte
public CTask_86F5FC__m24
public loc_65a7a6
.text segment byte public use32 'CODE'
CTask_86F5FC__m24:
mov eax, dword ptr fs:[0]
push -1
push offset _eh_handler_65a720
push eax
mov eax, dword ptr [esp + 010h]
mov dword ptr fs:[0], esp
push esi
push edi
push eax
mov edi, ecx
call near ptr sub_659990
test eax, eax
je short loc_65a7a6
lea esi, [eax + 4]
mov ecx, esi
mov edx, dword ptr [ecx]
add edi, 0Ch
mov dword ptr [edi], edx
mov eax, dword ptr [ecx + 4]
mov dword ptr [edi + 4], eax
mov ecx, dword ptr [ecx + 8]
push 028h
mov dword ptr [edi + 8], ecx
call near ptr _ZN5CTasknwEj
add esp, 4
mov dword ptr [esp + 018h], eax
test eax, eax
mov dword ptr [esp + 010h], 0
je short loc_65a7a6
mov edx, dword ptr ds:[unk_86fc88]
push 0
push 0
push edx
push 040000000h
push esi
push 6
mov ecx, eax
call near ptr CTaskComplexMoveGoToPointAndStandStill__ctor
mov ecx, dword ptr [esp + 8]
mov dword ptr fs:[0], ecx
pop edi
pop esi
add esp, 0Ch
ret 4
loc_65a7a6:
mov ecx, dword ptr [esp + 8]
pop edi
xor eax, eax
mov dword ptr fs:[0], ecx
pop esi
add esp, 0Ch
ret 4
db 090h,090h,090h,090h,090h
.text ends
end
