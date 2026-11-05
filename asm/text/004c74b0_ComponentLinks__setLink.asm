.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public ComponentLinks__setLink
.text segment byte public use32 'CODE'
ComponentLinks__setLink:
mov eax, dword ptr [ecx + 078h]
mov dx, word ptr [esp + 4]
mov word ptr [ecx + eax*2], dx
mov eax, dword ptr [ecx + 078h]
mov dx, word ptr [esp + 8]
mov word ptr [ecx + eax*2 + 03Ch], dx
inc dword ptr [ecx + 078h]
ret 8
db 090h
.text ends
end
