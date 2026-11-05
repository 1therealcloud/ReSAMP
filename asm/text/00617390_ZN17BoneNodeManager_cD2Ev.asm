.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN10BoneNode_cD2Ev:near
extern _ZN6List_cD2Ev:near
extern __vector_destructor:near
extern _eh_handler_617390:near
public _ZN17BoneNodeManager_cD2Ev
.text segment byte public use32 'CODE'
_ZN17BoneNodeManager_cD2Ev:
push -1
push offset _eh_handler_617390
mov eax, dword ptr fs:[0]
push eax
mov dword ptr fs:[0], esp
push ecx
push esi
mov esi, ecx
mov dword ptr [esp + 4], esi
lea ecx, [esi + 04C00h]
mov dword ptr [esp + 010h], 0
call near ptr _ZN6List_cD2Ev
push offset _ZN10BoneNode_cD2Ev
push 080h
push 098h
push esi
mov dword ptr [esp + 020h], 0FFFFFFFFh
call near ptr __vector_destructor
mov ecx, dword ptr [esp + 8]
pop esi
mov dword ptr fs:[0], ecx
add esp, 010h
ret
db 090h,090h,090h
.text ends
end
