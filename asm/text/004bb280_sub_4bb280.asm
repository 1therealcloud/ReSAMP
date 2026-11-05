.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN25CTaskComplexPolicePursuitC2Ev:near
extern _ZN5CTasknwEj:near
extern _eh_handler_4bb280:near
public sub_4bb280
public loc_4bb2bc
public loc_4bb2be
.text segment byte public use32 'CODE'
sub_4bb280:
push -1
push offset _eh_handler_4bb280
mov eax, dword ptr fs:[0]
push eax
mov dword ptr fs:[0], esp
push ecx
push esi
push 018h
mov esi, ecx
call near ptr _ZN5CTasknwEj
add esp, 4
mov dword ptr [esp + 4], eax
test eax, eax
mov dword ptr [esp + 010h], 0
je short loc_4bb2bc
mov ecx, eax
call near ptr _ZN25CTaskComplexPolicePursuitC2Ev
jmp short loc_4bb2be
loc_4bb2bc:
xor eax, eax
loc_4bb2be:
mov ecx, dword ptr [esp + 8]
mov dword ptr [esi + 024h], eax
pop esi
mov dword ptr fs:[0], ecx
add esp, 010h
ret 0Ch
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
