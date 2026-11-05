.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern Pads:byte
public _ZN4CPad6GetPadEi
.text segment byte public use32 'CODE'
_ZN4CPad6GetPadEi:
mov eax, dword ptr [esp + 4]
imul eax, eax, 0134h
add eax, offset Pads
ret
.text ends
end
