.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZTV11CTaskSimple:byte
public _ZN11CTaskSimpleC2Ev
.text segment byte public use32 'CODE'
_ZN11CTaskSimpleC2Ev:
mov eax, ecx
mov dword ptr [eax + 4], 0
mov dword ptr [eax], offset _ZTV11CTaskSimple
ret
.text ends
end
