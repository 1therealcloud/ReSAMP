.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern ??0CTaskSimpleWaitUntilAreaCodesMatch@@QAE@PAVCEntity@@@Z:near
extern _ZN5CTasknwEj:near
extern _eh_handler_4bbf50:near
public sub_4bbf50
public loc_4bbf98
public loc_4bbf9a
public loc_4bbf9d
.text segment byte public use32 'CODE'
sub_4bbf50:
mov eax, dword ptr fs:[0]
push -1
push offset _eh_handler_4bbf50
push eax
mov eax, dword ptr [esp + 010h]
mov dword ptr fs:[0], esp
push esi
mov esi, dword ptr [eax + 0Ch]
test esi, esi
push edi
mov edi, ecx
je short loc_4bbf9d
push 024h
call near ptr _ZN5CTasknwEj
add esp, 4
mov dword ptr [esp + 018h], eax
test eax, eax
mov dword ptr [esp + 010h], 0
je short loc_4bbf98
push esi
mov ecx, eax
call near ptr ??0CTaskSimpleWaitUntilAreaCodesMatch@@QAE@PAVCEntity@@@Z
jmp short loc_4bbf9a
loc_4bbf98:
xor eax, eax
loc_4bbf9a:
mov dword ptr [edi + 024h], eax
loc_4bbf9d:
mov ecx, dword ptr [esp + 8]
pop edi
mov dword ptr fs:[0], ecx
pop esi
add esp, 0Ch
ret 0Ch
.text ends
end
