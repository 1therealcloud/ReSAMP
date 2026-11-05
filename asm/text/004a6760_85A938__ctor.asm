.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN18FxInterpInfoU255_cC2Ev:near
extern _eh_handler_4a6760:near
extern _vmt_85A938:byte
public _85A938__ctor
.text segment byte public use32 'CODE'
_85A938__ctor:
push -1
push offset _eh_handler_4a6760
mov eax, dword ptr fs:[0]
push eax
mov dword ptr fs:[0], esp
push ecx
push esi
mov esi, ecx
mov dword ptr [esp + 4], esi
lea ecx, [esi + 8]
mov dword ptr [esp + 010h], 0
mov dword ptr [esi], offset _vmt_85A938
call near ptr _ZN18FxInterpInfoU255_cC2Ev
mov ecx, dword ptr [esp + 8]
mov word ptr [esi + 4], 04200h
mov byte ptr [esi + 0Eh], 0
mov eax, esi
pop esi
mov dword ptr fs:[0], ecx
add esp, 010h
ret
db 090h
.text ends
end
