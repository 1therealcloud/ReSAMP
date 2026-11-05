.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public dummy_564040
.text segment byte public use32 'CODE'
dummy_564040:
mov eax, ecx
mov dword ptr [eax], 0
mov dword ptr [eax + 4], 0
ret
.text ends
end
