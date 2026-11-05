.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN14FxMemoryPool_c6GetMemEii:near
extern _ZN19FxInterpInfoFloat_cC2Ev:near
extern _eh_handler_4a6a00:near
extern _vmt_85A95C:byte
extern unk_a9af2c:byte
public _85A95C__ctor
.text segment byte public use32 'CODE'
_85A95C__ctor:
push -1
push offset _eh_handler_4a6a00
mov eax, dword ptr fs:[0]
push eax
mov dword ptr fs:[0], esp
push ecx
push esi
mov esi, ecx
mov dword ptr [esp + 4], esi
lea ecx, [esi + 8]
mov dword ptr [esp + 010h], 0
mov dword ptr [esi], offset _vmt_85A95C
call near ptr _ZN19FxInterpInfoFloat_cC2Ev
mov al, 1
push 4
push 4
mov ecx, offset unk_a9af2c
mov byte ptr [esp + 018h], al
mov word ptr [esi + 4], 01001h
mov byte ptr [esi + 0Eh], al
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
