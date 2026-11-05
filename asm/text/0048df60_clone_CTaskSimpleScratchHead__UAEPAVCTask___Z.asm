.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern ??_7CTaskSimpleScratchHead@@6B@:byte
extern _ZN18CTaskSimpleRunAnimC2E12AssocGroupId11AnimationIdfiPKcb:near
extern _ZN5CTasknwEj:near
extern _eh_handler_48df60:near
extern aScratchhead:byte
public ?clone@CTaskSimpleScratchHead@@UAEPAVCTask@@@Z
public loc_48dfb6
.text segment byte public use32 'CODE'
?clone@CTaskSimpleScratchHead@@UAEPAVCTask@@@Z:
push -1
push offset _eh_handler_48df60
mov eax, dword ptr fs:[0]
push eax
mov dword ptr fs:[0], esp
push ecx
push esi
push 020h
call near ptr _ZN5CTasknwEj
mov esi, eax
add esp, 4
mov dword ptr [esp + 4], esi
xor eax, eax
cmp esi, eax
mov dword ptr [esp + 010h], eax
je short loc_48dfb6
push eax
push offset aScratchhead
push 01A5h
push 040800000h
push 087h
push eax
mov ecx, esi
call near ptr _ZN18CTaskSimpleRunAnimC2E12AssocGroupId11AnimationIdfiPKcb
mov dword ptr [esi], offset ??_7CTaskSimpleScratchHead@@6B@
mov eax, esi
loc_48dfb6:
mov ecx, dword ptr [esp + 8]
pop esi
mov dword ptr fs:[0], ecx
add esp, 010h
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
