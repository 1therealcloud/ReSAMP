.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN23CTaskSimplePlayerOnFootC2Ev:near
extern _ZN5CTasknwEj:near
extern _eh_handler_68aff0:near
public _ZNK23CTaskSimplePlayerOnFoot5CloneEv
public loc_68b036
.text segment byte public use32 'CODE'
_ZNK23CTaskSimplePlayerOnFoot5CloneEv:
push -1
push offset _eh_handler_68aff0
mov eax, dword ptr fs:[0]
push eax
mov dword ptr fs:[0], esp
push ecx
push 01Ch
call near ptr _ZN5CTasknwEj
add esp, 4
db 089h,044h,024h,00h ; mov dword ptr [esp], eax
test eax, eax
mov dword ptr [esp + 0Ch], 0
je short loc_68b036
mov ecx, eax
call near ptr _ZN23CTaskSimplePlayerOnFootC2Ev
mov ecx, dword ptr [esp + 4]
mov dword ptr fs:[0], ecx
add esp, 010h
ret
loc_68b036:
mov ecx, dword ptr [esp + 4]
xor eax, eax
mov dword ptr fs:[0], ecx
add esp, 010h
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
