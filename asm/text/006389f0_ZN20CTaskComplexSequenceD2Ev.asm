.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN12CTaskComplexD2Ev:near
extern _ZN20CTaskComplexSequence5FlushEv:near
extern _ZTV20CTaskComplexSequence:byte
extern _eh_handler_6389f0:near
public _ZN20CTaskComplexSequenceD2Ev
.text segment byte public use32 'CODE'
_ZN20CTaskComplexSequenceD2Ev:
push -1
push offset _eh_handler_6389f0
mov eax, dword ptr fs:[0]
push eax
mov dword ptr fs:[0], esp
push ecx
push esi
mov esi, ecx
mov dword ptr [esp + 4], esi
mov dword ptr [esi], offset _ZTV20CTaskComplexSequence
mov dword ptr [esp + 010h], 0
call near ptr _ZN20CTaskComplexSequence5FlushEv
mov ecx, esi
mov dword ptr [esp + 010h], 0FFFFFFFFh
call near ptr _ZN12CTaskComplexD2Ev
mov ecx, dword ptr [esp + 8]
pop esi
mov dword ptr fs:[0], ecx
add esp, 010h
ret
db 090h
.text ends
end
