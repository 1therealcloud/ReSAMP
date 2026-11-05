.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern ??0CTaskComplexJump@@QAE@I@Z:near
extern ??_7CTaskComplexClimb@@6B@:byte
extern _ZN5CTasknwEj:near
extern _eh_handler_46a650:near
public ?clone@CTaskComplexClimb@@UAEPAVCTask@@@Z
public loc_46a692
.text segment byte public use32 'CODE'
?clone@CTaskComplexClimb@@UAEPAVCTask@@@Z:
push -1
push offset _eh_handler_46a650
mov eax, dword ptr fs:[0]
push eax
mov dword ptr fs:[0], esp
push ecx
push esi
push 014h
call near ptr _ZN5CTasknwEj
mov esi, eax
add esp, 4
mov dword ptr [esp + 4], esi
xor eax, eax
cmp esi, eax
mov dword ptr [esp + 010h], eax
je short loc_46a692
push 1
mov ecx, esi
call near ptr ??0CTaskComplexJump@@QAE@I@Z
mov dword ptr [esi], offset ??_7CTaskComplexClimb@@6B@
mov eax, esi
loc_46a692:
mov ecx, dword ptr [esp + 8]
pop esi
mov dword ptr fs:[0], ecx
add esp, 010h
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
