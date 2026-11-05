.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN12CPatrolRoutedlEPv:near
extern _ZN12CTaskComplexD2Ev:near
extern _ZTV29CTaskComplexFollowPatrolRoute:byte
extern __vector_destructor:near
extern _eh_handler_6709f0:near
extern nullsub_85:near
public _ZN29CTaskComplexFollowPatrolRouteD2Ev
public loc_670a3e
.text segment byte public use32 'CODE'
_ZN29CTaskComplexFollowPatrolRouteD2Ev:
push -1
push offset _eh_handler_6709f0
mov eax, dword ptr fs:[0]
push eax
mov dword ptr fs:[0], esp
push ecx
push esi
mov esi, ecx
push edi
mov dword ptr [esp + 8], esi
mov dword ptr [esi], offset _ZTV29CTaskComplexFollowPatrolRoute
mov edi, dword ptr [esi + 01Ch]
test edi, edi
mov dword ptr [esp + 014h], 0
je short loc_670a3e
push offset nullsub_85
push 8
push 028h
lea eax, [edi + 4]
push eax
call near ptr __vector_destructor
push edi
call near ptr _ZN12CPatrolRoutedlEPv
add esp, 4
loc_670a3e:
mov ecx, esi
mov dword ptr [esp + 014h], 0FFFFFFFFh
call near ptr _ZN12CTaskComplexD2Ev
mov ecx, dword ptr [esp + 0Ch]
pop edi
pop esi
mov dword ptr fs:[0], ecx
add esp, 010h
ret
db 090h,090h
.text ends
end
