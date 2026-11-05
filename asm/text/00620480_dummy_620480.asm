.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public dummy_620480
.text segment byte public use32 'CODE'
dummy_620480:
mov eax, dword ptr [esp + 8]
mov dword ptr [eax + 0Ch], 0
mov byte ptr [eax + 019h], 1
ret
.text ends
end
