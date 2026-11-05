.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _feof
.text segment byte public use32 'CODE'
_feof:
mov eax, dword ptr [esp + 4]
mov eax, dword ptr [eax + 0Ch]
and eax, 010h
ret
.text ends
end
