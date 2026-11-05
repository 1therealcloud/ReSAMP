.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN14FxMemoryPool_c6GetMemEii:near
extern _ZN17FxInterpInfo255_cC2Ev:near
extern _ZTV18FxInfoSpriteRect_c:byte
extern _eh_handler_4a60b0:near
extern unk_a9af2c:byte
public _ZN18FxInfoSpriteRect_cC2Ev
.text segment byte public use32 'CODE'
_ZN18FxInfoSpriteRect_cC2Ev:
push -1
push offset _eh_handler_4a60b0
mov eax, dword ptr fs:[0]
push eax
mov dword ptr fs:[0], esp
push ecx
push esi
mov esi, ecx
mov dword ptr [esp + 4], esi
lea ecx, [esi + 8]
mov dword ptr [esp + 010h], 0
mov dword ptr [esi], offset _ZTV18FxInfoSpriteRect_c
call near ptr _ZN17FxInterpInfo255_cC2Ev
push 4
push 010h
mov ecx, offset unk_a9af2c
mov byte ptr [esp + 018h], 1
mov word ptr [esi + 4], 04004h
mov byte ptr [esi + 0Eh], 4
call near ptr _ZN14FxMemoryPool_c6GetMemEii
mov ecx, dword ptr [esp + 8]
mov dword ptr [esi + 014h], eax
mov eax, esi
pop esi
mov dword ptr fs:[0], ecx
add esp, 010h
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
