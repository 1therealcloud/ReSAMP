.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern __getptd:near
public _srand
.text segment byte public use32 'CODE'
_srand:
call near ptr __getptd
mov ecx, dword ptr [esp + 4]
mov dword ptr [eax + 014h], ecx
ret
.text ends
end
