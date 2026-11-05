.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN20CTaskSimpleGoToPointC2EiRK7CVectorfbb:near
extern _ZN5CTasknwEj:near
extern _eh_handler_66cc60:near
public CTask_86FD50__clone
public loc_66ccd0
.text segment byte public use32 'CODE'
CTask_86FD50__clone:
push -1
push offset _eh_handler_66cc60
mov eax, dword ptr fs:[0]
push eax
mov dword ptr fs:[0], esp
push ecx
push esi
push 030h
mov esi, ecx
call near ptr _ZN5CTasknwEj
add esp, 4
mov dword ptr [esp + 4], eax
test eax, eax
mov dword ptr [esp + 010h], 0
je short loc_66ccd0
xor edx, edx
mov dl, byte ptr [esi + 020h]
xor ecx, ecx
mov cl, dl
shr cl, 3
and edx, 0FFFFFF01h
and ecx, 0FFFFFF01h
push ecx
push edx
mov edx, dword ptr [esi + 018h]
push edx
mov edx, dword ptr [esi + 8]
lea ecx, [esi + 0Ch]
push ecx
push edx
mov ecx, eax
call near ptr _ZN20CTaskSimpleGoToPointC2EiRK7CVectorfbb
pop esi
mov ecx, dword ptr [esp + 4]
mov dword ptr fs:[0], ecx
add esp, 010h
ret
loc_66ccd0:
mov ecx, dword ptr [esp + 8]
xor eax, eax
pop esi
mov dword ptr fs:[0], ecx
add esp, 010h
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
