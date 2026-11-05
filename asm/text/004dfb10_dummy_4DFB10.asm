.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public dummy_4DFB10
.text segment byte public use32 'CODE'
dummy_4DFB10:
mov eax, ecx
mov byte ptr [eax + 014h], 0
mov word ptr [eax + 066Ah], 4
ret
.text ends
end
