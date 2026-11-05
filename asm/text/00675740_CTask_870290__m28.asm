.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN18CTaskSimpleRunAnimC2E12AssocGroupId11AnimationIdfb:near
extern _ZN5CTasknwEj:near
extern _eh_handler_675740:near
public CTask_870290__m28
public loc_6757a1
public loc_6757b4
.text segment byte public use32 'CODE'
CTask_870290__m28:
push -1
push offset _eh_handler_675740
mov eax, dword ptr fs:[0]
push eax
mov dword ptr fs:[0], esp
push ecx
mov al, byte ptr [ecx + 0Ch]
test al, al
je short loc_6757b4
push 020h
mov byte ptr [ecx + 0Ch], 0
call near ptr _ZN5CTasknwEj
add esp, 4
db 089h,044h,024h,00h ; mov dword ptr [esp], eax
test eax, eax
mov dword ptr [esp + 0Ch], 0
je short loc_6757a1
push 0
push 040800000h
push 0147h
push 056h
mov ecx, eax
call near ptr _ZN18CTaskSimpleRunAnimC2E12AssocGroupId11AnimationIdfb
mov ecx, dword ptr [esp + 4]
mov dword ptr fs:[0], ecx
add esp, 010h
ret 4
loc_6757a1:
xor eax, eax
mov ecx, dword ptr [esp + 4]
mov dword ptr fs:[0], ecx
add esp, 010h
ret 4
loc_6757b4:
mov eax, dword ptr [ecx + 8]
mov ecx, dword ptr [esp + 4]
mov dword ptr fs:[0], ecx
add esp, 010h
ret 4
db 090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
