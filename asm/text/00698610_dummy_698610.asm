.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public dummy_698610
.text segment byte public use32 'CODE'
dummy_698610:
mov eax, dword ptr [esp + 8]
mov ecx, dword ptr [esp + 0Ch]
mov byte ptr [eax], 0
mov byte ptr [ecx], 0
ret
db 090h
.text ends
end
