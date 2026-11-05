.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _ferror
.text segment byte public use32 'CODE'
_ferror:
mov eax, dword ptr [esp + 4]
mov eax, dword ptr [eax + 0Ch]
and eax, 020h
ret
.text ends
end
