.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _sub_411CA0
.text segment byte public use32 'CODE'
_sub_411CA0:
mov eax, dword ptr [esp + 4]
mov dword ptr [ecx + 4], eax
mov byte ptr [ecx], 0
mov al, 1
ret 4
db 090h
.text ends
end
