.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN14FxMemoryPool_c6GetMemEii:near
extern _ZN19FxInterpInfoFloat_cC2Ev:near
extern _ZTV15FxInfoEmAngle_c:byte
extern _eh_handler_4a4e90:near
extern unk_a9af2c:byte
public _ZN15FxInfoEmAngle_cC2Ev
.text segment byte public use32 'CODE'
_ZN15FxInfoEmAngle_cC2Ev:
push -1
push offset _eh_handler_4a4e90
mov eax, dword ptr fs:[0]
push eax
mov dword ptr fs:[0], esp
push ecx
push esi
mov esi, ecx
mov dword ptr [esp + 4], esi
lea ecx, [esi + 8]
mov dword ptr [esp + 010h], 0
mov dword ptr [esi], offset _ZTV15FxInfoEmAngle_c
call near ptr _ZN19FxInterpInfoFloat_cC2Ev
push 4
push 8
mov ecx, offset unk_a9af2c
mov byte ptr [esp + 018h], 1
mov word ptr [esi + 4], 01020h
mov byte ptr [esi + 0Eh], 2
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
