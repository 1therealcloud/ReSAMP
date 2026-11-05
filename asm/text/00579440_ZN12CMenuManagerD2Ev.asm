.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN12CMenuManager14UnloadTexturesEv:near
extern _ZN9CSprite2dD2Ev:near
extern __vector_destructor:near
extern _eh_handler_579440:near
public _ZN12CMenuManagerD2Ev
.text segment byte public use32 'CODE'
_ZN12CMenuManagerD2Ev:
push -1
push offset _eh_handler_579440
mov eax, dword ptr fs:[0]
push eax
mov dword ptr fs:[0], esp
push ecx
push esi
mov esi, ecx
mov dword ptr [esp + 4], esi
mov dword ptr [esp + 010h], 0
call near ptr _ZN12CMenuManager14UnloadTexturesEv
push offset _ZN9CSprite2dD2Ev
push 019h
push 4
add esi, 0F8h
push esi
mov dword ptr [esp + 020h], 0FFFFFFFFh
call near ptr __vector_destructor
mov ecx, dword ptr [esp + 8]
pop esi
mov dword ptr fs:[0], ecx
add esp, 010h
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
