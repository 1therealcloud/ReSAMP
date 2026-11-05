.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN10BoneNode_cC2Ev:near
extern _ZN10BoneNode_cD2Ev:near
extern _ZN6List_cC2Ev:near
extern __vector_constructor:near
extern _eh_handler_617330:near
public _ZN17BoneNodeManager_cC2Ev
.text segment byte public use32 'CODE'
_ZN17BoneNodeManager_cC2Ev:
push -1
push offset _eh_handler_617330
mov eax, dword ptr fs:[0]
push eax
mov dword ptr fs:[0], esp
push ecx
push esi
push offset _ZN10BoneNode_cD2Ev
push offset _ZN10BoneNode_cC2Ev
push 080h
mov esi, ecx
push 098h
push esi
mov dword ptr [esp + 018h], esi
call near ptr __vector_constructor
lea ecx, [esi + 04C00h]
mov dword ptr [esp + 010h], 0
call near ptr _ZN6List_cC2Ev
mov ecx, dword ptr [esp + 8]
mov eax, esi
pop esi
mov dword ptr fs:[0], ecx
add esp, 010h
ret
db 090h,090h,090h,090h
.text ends
end
