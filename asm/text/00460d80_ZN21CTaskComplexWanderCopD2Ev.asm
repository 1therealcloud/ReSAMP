.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN18CTaskComplexWanderD2Ev:near
extern _ZTV21CTaskComplexWanderCop:byte
extern _eh_handler_460d80:near
public _ZN21CTaskComplexWanderCopD2Ev
public loc_460db8
.text segment byte public use32 'CODE'
_ZN21CTaskComplexWanderCopD2Ev:
push -1
push offset _eh_handler_460d80
mov eax, dword ptr fs:[0]
push eax
mov dword ptr fs:[0], esp
push ecx
push esi
mov esi, ecx
mov dword ptr [esp + 4], esi
mov dword ptr [esi], offset _ZTV21CTaskComplexWanderCop
mov ecx, dword ptr [esi + 028h]
test ecx, ecx
mov dword ptr [esp + 010h], 0
je short loc_460db8
mov eax, dword ptr [ecx]
push 1
call dword ptr [eax]
loc_460db8:
mov ecx, esi
mov dword ptr [esp + 010h], 0FFFFFFFFh
call near ptr _ZN18CTaskComplexWanderD2Ev
mov ecx, dword ptr [esp + 8]
pop esi
mov dword ptr fs:[0], ecx
add esp, 010h
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
