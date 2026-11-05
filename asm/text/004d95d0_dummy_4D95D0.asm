.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public dummy_4D95D0
.text segment byte public use32 'CODE'
dummy_4D95D0:
mov eax, dword ptr [ecx + 0D9Ch]
mov ecx, dword ptr [eax + 018h]
mov al, byte ptr [ecx]
ret
db 090h,090h,090h,090h
.text ends
end
