.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN18CTaskSimpleRunAnimC2E12AssocGroupId11AnimationIdfb:near
extern _ZN5CTasknwEj:near
extern _eh_handler_649310:near
public CTask_86F044__m24
public loc_649377
public loc_6493b2
.text segment byte public use32 'CODE'
CTask_86F044__m24:
push -1
push offset _eh_handler_649310
mov eax, dword ptr fs:[0]
push eax
mov dword ptr fs:[0], esp
push ecx
mov eax, dword ptr [ecx + 0Ch]
mov ecx, dword ptr [eax + 0384h]
mov eax, dword ptr [ecx + 0CCh]
test ah, 4
push 020h
je short loc_649377
call near ptr _ZN5CTasknwEj
add esp, 4
db 089h,044h,024h,00h ; mov dword ptr [esp], eax
test eax, eax
mov dword ptr [esp + 0Ch], 0
je short loc_6493b2
push 0
push 03F800000h
push 03Ch
mov ecx, eax
push 0
call near ptr _ZN18CTaskSimpleRunAnimC2E12AssocGroupId11AnimationIdfb
mov ecx, dword ptr [esp + 4]
mov dword ptr fs:[0], ecx
add esp, 010h
ret 4
loc_649377:
call near ptr _ZN5CTasknwEj
add esp, 4
db 089h,044h,024h,00h ; mov dword ptr [esp], eax
test eax, eax
mov dword ptr [esp + 0Ch], 1
je short loc_6493b2
push 0
push 03F800000h
push 051h
mov ecx, eax
push 0
call near ptr _ZN18CTaskSimpleRunAnimC2E12AssocGroupId11AnimationIdfb
mov ecx, dword ptr [esp + 4]
mov dword ptr fs:[0], ecx
add esp, 010h
ret 4
loc_6493b2:
mov ecx, dword ptr [esp + 4]
xor eax, eax
mov dword ptr fs:[0], ecx
add esp, 010h
ret 4
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
