.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _ZN10ListItem_cC2Ev
.text segment byte public use32 'CODE'
_ZN10ListItem_cC2Ev:
mov eax, ecx
mov dword ptr [eax], 0
mov dword ptr [eax + 4], 0
ret
.text ends
end
