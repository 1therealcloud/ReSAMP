.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _ZN9CPathFind6ReInitEv
.text segment byte public use32 'CODE'
_ZN9CPathFind6ReInitEv:
xor eax, eax
mov byte ptr [ecx + 03C6Ch], al
mov dword ptr [ecx + 03568h], eax
ret
db 090h
.text ends
end
