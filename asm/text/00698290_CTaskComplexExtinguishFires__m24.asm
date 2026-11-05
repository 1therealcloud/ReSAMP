.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern CTaskComplexMoveGoToPointAndStandStill__ctor:near
extern _ZN5CTasknwEj:near
extern _eh_handler_698290:near
extern sub_697600:near
extern unk_86fc88:byte
public CTaskComplexExtinguishFires__m24
public loc_698306
public loc_69830d
.text segment byte public use32 'CODE'
CTaskComplexExtinguishFires__m24:
mov eax, dword ptr fs:[0]
push -1
push offset _eh_handler_698290
push eax
mov eax, dword ptr [esp + 010h]
mov dword ptr fs:[0], esp
push esi
push edi
push eax
mov edi, ecx
call near ptr sub_697600
mov esi, eax
test esi, esi
je short loc_698306
push 028h
mov dword ptr [edi + 0Ch], esi
call near ptr _ZN5CTasknwEj
add esp, 4
mov dword ptr [esp + 018h], eax
test eax, eax
mov dword ptr [esp + 010h], 0
je short loc_69830d
mov ecx, dword ptr ds:[unk_86fc88]
push 0
push 0
push ecx
push 03FC00000h
add esi, 4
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
loc_698306:
mov dword ptr [edi + 0Ch], 0
loc_69830d:
mov ecx, dword ptr [esp + 8]
pop edi
xor eax, eax
mov dword ptr fs:[0], ecx
pop esi
add esp, 0Ch
ret 4
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
