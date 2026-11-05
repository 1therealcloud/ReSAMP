.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern ??0CTaskComplexHandsignalAnim@@QAE@II@Z:near
extern _ZN12CTaskManager16SetTaskSecondaryEP5CTaski:near
extern _ZN5CTasknwEj:near
extern _ZN7CEntity13GetIsOnScreenEv:near
extern _ZNK12CTaskManager16GetTaskSecondaryEi:near
extern _eh_handler_660940:near
public CTask_86FA68__m1C
public loc_6609b0
public loc_6609b2
public loc_6609cf
public loc_6609e5
public loc_660a01
public loc_660a13
.text segment byte public use32 'CODE'
CTask_86FA68__m1C:
mov eax, dword ptr fs:[0]
push -1
push offset _eh_handler_660940
push eax
mov dword ptr fs:[0], esp
push ebx
push esi
push edi
mov edi, dword ptr [esp + 01Ch]
mov ebx, ecx
mov ecx, edi
call near ptr _ZN7CEntity13GetIsOnScreenEv
test al, al
je near ptr loc_660a13
mov eax, dword ptr [edi + 047Ch]
push 4
lea ecx, [eax + 4]
call near ptr _ZNK12CTaskManager16GetTaskSecondaryEi
mov esi, eax
mov al, byte ptr [ebx + 8]
test al, al
jne short loc_660a01
test esi, esi
jne short loc_6609e5
push 018h
call near ptr _ZN5CTasknwEj
add esp, 4
mov dword ptr [esp + 01Ch], eax
test eax, eax
mov dword ptr [esp + 014h], esi
je short loc_6609b0
push 040800000h
push -1
mov ecx, eax
call near ptr ??0CTaskComplexHandsignalAnim@@QAE@II@Z
jmp short loc_6609b2
loc_6609b0:
xor eax, eax
loc_6609b2:
mov ecx, dword ptr [edi + 047Ch]
push 4
push eax
add ecx, 4
mov dword ptr [esp + 01Ch], 0FFFFFFFFh
call near ptr _ZN12CTaskManager16SetTaskSecondaryEP5CTaski
mov byte ptr [ebx + 8], 1
loc_6609cf:
xor al, al
mov ecx, dword ptr [esp + 0Ch]
mov dword ptr fs:[0], ecx
pop edi
pop esi
pop ebx
add esp, 0Ch
ret 4
loc_6609e5:
mov eax, dword ptr [esi]
mov ecx, esi
call dword ptr [eax + 010h]
cmp eax, 01AAh
je short loc_660a13
mov edx, dword ptr [esi]
push 0
push 1
push edi
mov ecx, esi
call dword ptr [edx + 018h]
jmp short loc_6609cf
loc_660a01:
test esi, esi
je short loc_660a13
mov eax, dword ptr [esi]
mov ecx, esi
call dword ptr [eax + 010h]
cmp eax, 01AAh
je short loc_6609cf
loc_660a13:
mov ecx, dword ptr [esp + 0Ch]
pop edi
pop esi
mov al, 1
mov dword ptr fs:[0], ecx
pop ebx
add esp, 0Ch
ret 4
db 090h,090h,090h,090h,090h,090h,090h
.text ends
end
