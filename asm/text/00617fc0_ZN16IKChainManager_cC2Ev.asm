.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN6List_cC2Ev:near
extern _ZN9IKChain_cC2Ev:near
extern _ZN9IKChain_cD2Ev:near
extern __vector_constructor:near
extern _eh_handler_617fc0:near
public _ZN16IKChainManager_cC2Ev
.text segment byte public use32 'CODE'
_ZN16IKChainManager_cC2Ev:
push -1
push offset _eh_handler_617fc0
mov eax, dword ptr fs:[0]
push eax
mov dword ptr fs:[0], esp
push ecx
push esi
push offset _ZN9IKChain_cD2Ev
push offset _ZN9IKChain_cC2Ev
push 020h
mov esi, ecx
push 058h
push esi
mov dword ptr [esp + 018h], esi
call near ptr __vector_constructor
lea ecx, [esi + 0B00h]
mov dword ptr [esp + 010h], 0
call near ptr _ZN6List_cC2Ev
lea ecx, [esi + 0B0Ch]
mov byte ptr [esp + 010h], 1
call near ptr _ZN6List_cC2Ev
mov ecx, dword ptr [esp + 8]
mov eax, esi
pop esi
mov dword ptr fs:[0], ecx
add esp, 010h
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
