.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN14FxMemoryPool_cD2Ev:near
extern _ZN6List_cD2Ev:near
extern _eh_handler_4a90a0:near
public _ZN11FxManager_cD2Ev
.text segment byte public use32 'CODE'
_ZN11FxManager_cD2Ev:
push -1
push offset _eh_handler_4a90a0
mov eax, dword ptr fs:[0]
push eax
mov dword ptr fs:[0], esp
push ecx
push esi
mov esi, ecx
mov dword ptr [esp + 4], esi
lea ecx, [esi + 0ACh]
mov dword ptr [esp + 010h], 2
call near ptr _ZN14FxMemoryPool_cD2Ev
lea ecx, [esi + 01Ch]
mov byte ptr [esp + 010h], 1
call near ptr _ZN6List_cD2Ev
lea ecx, [esi + 0Ch]
mov byte ptr [esp + 010h], 0
call near ptr _ZN6List_cD2Ev
mov ecx, esi
mov dword ptr [esp + 010h], 0FFFFFFFFh
call near ptr _ZN6List_cD2Ev
mov ecx, dword ptr [esp + 8]
pop esi
mov dword ptr fs:[0], ecx
add esp, 010h
ret
db 090h,090h,090h,090h,090h,090h,090h
.text ends
end
