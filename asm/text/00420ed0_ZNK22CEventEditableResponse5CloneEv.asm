.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _ZNK22CEventEditableResponse5CloneEv
.text segment byte public use32 'CODE'
_ZNK22CEventEditableResponse5CloneEv:
push esi
mov esi, ecx
mov eax, dword ptr [esi]
call dword ptr [eax + 040h]
mov cx, word ptr [esi + 0Eh]
mov word ptr [eax + 0Eh], cx
mov dx, word ptr [esi + 010h]
mov word ptr [eax + 010h], dx
mov cl, byte ptr [esi + 0Ch]
mov byte ptr [eax + 0Ch], cl
pop esi
ret
.text ends
end
