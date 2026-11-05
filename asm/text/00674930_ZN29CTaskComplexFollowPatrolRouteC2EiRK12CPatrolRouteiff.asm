.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN12CPatrolRouteC2Ev:near
extern _ZN12CPatrolRoutenwEj:near
extern _ZN12CTaskComplexC2Ev:near
extern _ZN29CTaskComplexFollowPatrolRoute8SetRouteERK12CPatrolRouteffb:near
extern _ZTV29CTaskComplexFollowPatrolRoute:byte
extern _eh_handler_674930:near
public _ZN29CTaskComplexFollowPatrolRouteC2EiRK12CPatrolRouteiff
public loc_67499e
public loc_6749a0
.text segment byte public use32 'CODE'
_ZN29CTaskComplexFollowPatrolRouteC2EiRK12CPatrolRouteiff:
push -1
push offset _eh_handler_674930
mov eax, dword ptr fs:[0]
push eax
mov dword ptr fs:[0], esp
push ecx
push esi
mov esi, ecx
mov dword ptr [esp + 4], esi
call near ptr _ZN12CTaskComplexC2Ev
mov cx, word ptr [esp + 018h]
mov ax, word ptr [esp + 020h]
mov word ptr [esi + 010h], cx
mov ecx, dword ptr [esi + 020h]
and ecx, 0FFFFFFFDh
push 01A4h
mov dword ptr [esp + 014h], 0
mov dword ptr [esi], offset _ZTV29CTaskComplexFollowPatrolRoute
mov word ptr [esi + 0Ch], ax
mov dword ptr [esi + 020h], ecx
call near ptr _ZN12CPatrolRoutenwEj
add esp, 4
mov dword ptr [esp + 020h], eax
test eax, eax
mov byte ptr [esp + 010h], 1
je short loc_67499e
mov ecx, eax
call near ptr _ZN12CPatrolRouteC2Ev
jmp short loc_6749a0
loc_67499e:
xor eax, eax
loc_6749a0:
mov edx, dword ptr [esp + 01Ch]
push edx
mov ecx, eax
mov dword ptr [esi + 01Ch], eax
call near ptr _ZN29CTaskComplexFollowPatrolRoute8SetRouteERK12CPatrolRouteffb
mov eax, dword ptr [esp + 024h]
mov ecx, dword ptr [esp + 028h]
mov dword ptr [esi + 014h], eax
mov eax, dword ptr [esi + 020h]
mov dword ptr [esi + 018h], ecx
mov ecx, dword ptr [esp + 8]
or eax, 1
mov dword ptr [esi + 020h], eax
mov word ptr [esi + 012h], 0
mov word ptr [esi + 0Eh], 0
mov eax, esi
pop esi
mov dword ptr fs:[0], ecx
add esp, 010h
ret 014h
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
