.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZTV5CTask:byte
public _ZN5CTaskC2Ev
.text segment byte public use32 'CODE'
_ZN5CTaskC2Ev:
mov eax, ecx
mov dword ptr [eax], offset _ZTV5CTask
mov dword ptr [eax + 4], 0
ret
.text ends
end
