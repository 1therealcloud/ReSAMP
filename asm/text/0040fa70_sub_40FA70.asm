.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _sub_40FA70
.text segment byte public use32 'CODE'
_sub_40FA70:
mov eax, dword ptr [ecx + 4]
mov ecx, dword ptr [esp + 4]
mov al, byte ptr [ecx + eax*1]
shr al, 7
ret 4
.text ends
end
