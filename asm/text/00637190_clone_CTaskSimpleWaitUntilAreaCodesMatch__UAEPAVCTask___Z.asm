.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern ??0CTaskSimpleWaitUntilAreaCodesMatch@@QAE@PAVCEntity@@@Z:near
extern _ZN5CTasknwEj:near
extern _eh_handler_637190:near
public ?clone@CTaskSimpleWaitUntilAreaCodesMatch@@UAEPAVCTask@@@Z
public loc_6371de
.text segment byte public use32 'CODE'
?clone@CTaskSimpleWaitUntilAreaCodesMatch@@UAEPAVCTask@@@Z:
push -1
push offset _eh_handler_637190
mov eax, dword ptr fs:[0]
push eax
mov dword ptr fs:[0], esp
push ecx
push esi
push 024h
mov esi, ecx
call near ptr _ZN5CTasknwEj
add esp, 4
mov dword ptr [esp + 4], eax
test eax, eax
mov dword ptr [esp + 010h], 0
je short loc_6371de
mov ecx, dword ptr [esi + 020h]
push ecx
mov ecx, eax
call near ptr ??0CTaskSimpleWaitUntilAreaCodesMatch@@QAE@PAVCEntity@@@Z
pop esi
mov ecx, dword ptr [esp + 4]
mov dword ptr fs:[0], ecx
add esp, 010h
ret
loc_6371de:
mov ecx, dword ptr [esp + 8]
xor eax, eax
pop esi
mov dword ptr fs:[0], ecx
add esp, 010h
ret
.text ends
end
