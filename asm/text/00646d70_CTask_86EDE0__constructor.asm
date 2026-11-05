.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern CTask_86EDBC__constructor:near
extern _ZN11CTaskSimpleC2Ev:near
extern _ZN20CTaskSimpleGoToPointC2EiRK7CVectorfbb:near
extern _ZN5CTasknwEj:near
extern __vt__CTask_86EDE0:byte
extern _eh_handler_646d70:near
extern unk_86fc78:byte
public CTask_86EDE0__constructor
public loc_646dd7
public loc_646dd9
public loc_646e0d
public loc_646e0f
.text segment byte public use32 'CODE'
CTask_86EDE0__constructor:
push -1
push offset _eh_handler_646d70
mov eax, dword ptr fs:[0]
push eax
mov dword ptr fs:[0], esp
sub esp, 8
push esi
mov esi, ecx
mov dword ptr [esp + 4], esi
call near ptr _ZN11CTaskSimpleC2Ev
push 030h
mov dword ptr [esp + 018h], 0
mov dword ptr [esi], offset __vt__CTask_86EDE0
call near ptr _ZN5CTasknwEj
add esp, 4
mov dword ptr [esp + 8], eax
test eax, eax
mov byte ptr [esp + 014h], 1
je short loc_646dd7
mov ecx, dword ptr ds:[unk_86fc78]
mov edx, dword ptr [esp + 024h]
push 0
push 0
push ecx
mov ecx, dword ptr [esp + 034h]
push edx
push ecx
mov ecx, eax
call near ptr _ZN20CTaskSimpleGoToPointC2EiRK7CVectorfbb
jmp short loc_646dd9
loc_646dd7:
xor eax, eax
loc_646dd9:
push 014h
mov byte ptr [esp + 018h], 0
mov dword ptr [esi + 8], eax
call near ptr _ZN5CTasknwEj
add esp, 4
mov dword ptr [esp + 024h], eax
test eax, eax
mov byte ptr [esp + 014h], 2
je short loc_646e0d
mov edx, dword ptr [esp + 020h]
mov ecx, dword ptr [esp + 01Ch]
push 0
push edx
push ecx
mov ecx, eax
call near ptr CTask_86EDBC__constructor
jmp short loc_646e0f
loc_646e0d:
xor eax, eax
loc_646e0f:
mov ecx, dword ptr [esp + 0Ch]
mov dword ptr [esi + 0Ch], eax
mov eax, esi
pop esi
mov dword ptr fs:[0], ecx
add esp, 014h
ret 010h
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
