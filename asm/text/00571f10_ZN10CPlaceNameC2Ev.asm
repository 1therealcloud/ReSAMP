.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _ZN10CPlaceNameC2Ev
.text segment byte public use32 'CODE'
_ZN10CPlaceNameC2Ev:
mov eax, ecx
mov dword ptr [eax], 0
mov word ptr [eax + 4], 0
ret
db 090h
.text ends
end
