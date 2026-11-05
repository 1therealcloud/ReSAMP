.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _vmt_85C6CC:byte
public _85C6CC__constructor
.text segment byte public use32 'CODE'
_85C6CC__constructor:
mov eax, ecx
or ecx, 0FFFFFFFFh
mov word ptr [eax + 6], cx
mov word ptr [eax + 8], cx
xor ecx, ecx
mov dword ptr [eax], offset _vmt_85C6CC
mov word ptr [eax + 0Ah], cx
mov dword ptr [eax + 0Ch], ecx
mov dword ptr [eax + 010h], ecx
ret
.text ends
end
