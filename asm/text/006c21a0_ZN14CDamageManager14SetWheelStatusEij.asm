.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _ZN14CDamageManager14SetWheelStatusEij
.text segment byte public use32 'CODE'
_ZN14CDamageManager14SetWheelStatusEij:
mov al, byte ptr [esp + 8]
mov edx, dword ptr [esp + 4]
mov byte ptr [edx + ecx*1 + 5], al
ret 8
db 090h
.text ends
end
