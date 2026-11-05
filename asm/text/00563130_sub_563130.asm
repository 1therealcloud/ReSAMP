.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN18CPtrListDoubleLink5FlushEv:near
extern _ZN18CPtrListSingleLink5FlushEv:near
extern _eh_handler_563130:near
public sub_563130
.text segment byte public use32 'CODE'
sub_563130:
push -1
push offset _eh_handler_563130
mov eax, dword ptr fs:[0]
push eax
mov dword ptr fs:[0], esp
push ecx
push esi
mov esi, ecx
mov dword ptr [esp + 4], esi
lea ecx, [esi + 4]
mov dword ptr [esp + 010h], 0
call near ptr _ZN18CPtrListDoubleLink5FlushEv
mov ecx, esi
mov dword ptr [esp + 010h], 0FFFFFFFFh
call near ptr _ZN18CPtrListSingleLink5FlushEv
mov ecx, dword ptr [esp + 8]
pop esi
mov dword ptr fs:[0], ecx
add esp, 010h
ret
db 090h,090h,090h,090h
.text ends
end
