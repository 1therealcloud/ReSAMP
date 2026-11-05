.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN10FxSphere_cC2Ev:near
extern _ZN14FxMemoryPool_cC2Ev:near
extern _ZN6List_cC2Ev:near
extern _eh_handler_4a9470:near
public _ZN11FxManager_cC2Ev
.text segment byte public use32 'CODE'
_ZN11FxManager_cC2Ev:
push -1
push offset _eh_handler_4a9470
mov eax, dword ptr fs:[0]
push eax
mov dword ptr fs:[0], esp
push ecx
push esi
mov esi, ecx
mov dword ptr [esp + 4], esi
call near ptr _ZN6List_cC2Ev
lea ecx, [esi + 0Ch]
mov dword ptr [esp + 010h], 0
call near ptr _ZN6List_cC2Ev
lea ecx, [esi + 01Ch]
mov byte ptr [esp + 010h], 1
call near ptr _ZN6List_cC2Ev
lea ecx, [esi + 034h]
mov byte ptr [esp + 010h], 2
call near ptr _ZN10FxSphere_cC2Ev
lea ecx, [esi + 0ACh]
call near ptr _ZN14FxMemoryPool_cC2Ev
mov ecx, dword ptr [esp + 8]
mov dword ptr [esi + 018h], 0
mov eax, esi
pop esi
mov dword ptr fs:[0], ecx
add esp, 010h
ret
.text ends
end
