.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN17FxInterpInfo255_cC2Ev:near
extern _ZTV16FxInfoHeatHaze_c:byte
extern _eh_handler_4a61a0:near
public _ZN16FxInfoHeatHaze_cC2Ev
.text segment byte public use32 'CODE'
_ZN16FxInfoHeatHaze_cC2Ev:
push -1
push offset _eh_handler_4a61a0
mov eax, dword ptr fs:[0]
push eax
mov dword ptr fs:[0], esp
push ecx
push esi
mov esi, ecx
mov dword ptr [esp + 4], esi
lea ecx, [esi + 8]
mov dword ptr [esp + 010h], 0
mov dword ptr [esi], offset _ZTV16FxInfoHeatHaze_c
call near ptr _ZN17FxInterpInfo255_cC2Ev
mov ecx, dword ptr [esp + 8]
mov word ptr [esi + 4], 04008h
mov byte ptr [esi + 0Eh], 0
mov eax, esi
pop esi
mov dword ptr fs:[0], ecx
add esp, 010h
ret
db 090h
.text ends
end
