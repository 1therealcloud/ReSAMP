.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN21CTaskSimpleStandStillC2Eibbf:near
extern _ZN5CTasknwEj:near
extern _eh_handler_622890:near
public CTask_86DA98__m20
public loc_6228e3
.text segment byte public use32 'CODE'
CTask_86DA98__m20:
push -1
push offset _eh_handler_622890
mov eax, dword ptr fs:[0]
push eax
mov dword ptr fs:[0], esp
push ecx
push 020h
call near ptr _ZN5CTasknwEj
add esp, 4
db 089h,044h,024h,00h ; mov dword ptr [esp], eax
test eax, eax
mov dword ptr [esp + 0Ch], 0
je short loc_6228e3
push 041000000h
push 0
push 1
push 0
mov ecx, eax
call near ptr _ZN21CTaskSimpleStandStillC2Eibbf
mov ecx, dword ptr [esp + 4]
mov dword ptr fs:[0], ecx
add esp, 010h
ret 4
loc_6228e3:
mov ecx, dword ptr [esp + 4]
xor eax, eax
mov dword ptr fs:[0], ecx
add esp, 010h
ret 4
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
