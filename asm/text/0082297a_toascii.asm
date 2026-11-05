.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public ___toascii
.text segment byte public use32 'CODE'
___toascii:
mov eax, dword ptr [esp + 4]
and eax, 07Fh
ret
.text ends
end
