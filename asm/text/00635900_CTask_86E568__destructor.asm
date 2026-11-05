.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN12CTaskComplexD2Ev:near
extern _ZTV28CTaskComplexUseScriptedBrain:byte
extern _eh_handler_635900:near
extern sub_6357f0:near
public CTask_86E568__destructor
public loc_635942
.text segment byte public use32 'CODE'
CTask_86E568__destructor:
push -1
push offset _eh_handler_635900
mov eax, dword ptr fs:[0]
push eax
mov dword ptr fs:[0], esp
push ecx
push esi
mov esi, ecx
mov dword ptr [esp + 4], esi
mov dword ptr [esi], offset _ZTV28CTaskComplexUseScriptedBrain
mov eax, dword ptr [esi + 018h]
test eax, eax
mov dword ptr [esp + 010h], 0
je short loc_635942
push eax
call near ptr sub_6357f0
add esp, 4
mov dword ptr [esi + 018h], 0
loc_635942:
mov ecx, esi
mov dword ptr [esp + 010h], 0FFFFFFFFh
call near ptr _ZN12CTaskComplexD2Ev
mov ecx, dword ptr [esp + 8]
pop esi
mov dword ptr fs:[0], ecx
add esp, 010h
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
