.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _RwEngineInstance:byte
extern _WorldAtomicSync:near
extern unk_c925a8:byte
public _WorldInitAtomicExt
.text segment byte public use32 'CODE'
_WorldInitAtomicExt:
mov eax, dword ptr [esp + 4]
mov ecx, dword ptr ds:[unk_c925a8]
add ecx, eax
mov dword ptr [ecx], 0
mov edx, dword ptr ds:[_RwEngineInstance]
mov dx, word ptr [edx + 8]
dec dx
mov word ptr [eax + 060h], dx
mov edx, dword ptr [eax + 010h]
mov dword ptr [ecx + 4], edx
mov dword ptr [eax + 010h], offset _WorldAtomicSync
ret
.text ends
end
