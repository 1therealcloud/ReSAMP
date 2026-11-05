.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN15CTaskSimpleDeadC2Eib:near
extern _ZN5CTasknwEj:near
extern _eh_handler_4b9400:near
public _ZN13CEventHandler22ComputeDeadPedResponseEP6CEventP5CTaskS3_
public loc_4b9451
public loc_4b9453
.text segment byte public use32 'CODE'
_ZN13CEventHandler22ComputeDeadPedResponseEP6CEventP5CTaskS3_:
push -1
push offset _eh_handler_4b9400
mov eax, dword ptr fs:[0]
push eax
mov dword ptr fs:[0], esp
push ecx
mov eax, dword ptr [esp + 014h]
push esi
push edi
mov edi, dword ptr [eax + 010h]
mov al, byte ptr [eax + 0Ch]
push 010h
mov esi, ecx
mov byte ptr [esp + 020h], al
call near ptr _ZN5CTasknwEj
add esp, 4
mov dword ptr [esp + 8], eax
test eax, eax
mov dword ptr [esp + 014h], 0
je short loc_4b9451
mov ecx, dword ptr [esp + 01Ch]
push ecx
push edi
mov ecx, eax
call near ptr _ZN15CTaskSimpleDeadC2Eib
jmp short loc_4b9453
loc_4b9451:
xor eax, eax
loc_4b9453:
mov ecx, dword ptr [esp + 0Ch]
mov dword ptr [esi + 024h], eax
pop edi
pop esi
mov dword ptr fs:[0], ecx
add esp, 010h
ret 0Ch
db 090h,090h,090h,090h,090h,090h,090h
.text ends
end
