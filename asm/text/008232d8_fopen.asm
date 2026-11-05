.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _fsopen:near
public _fopen
.text segment byte public use32 'CODE'
_fopen:
push 040h
push dword ptr [esp + 0Ch]
push dword ptr [esp + 0Ch]
call near ptr _fsopen
add esp, 0Ch
ret
db 0CCh,0CCh,0CCh,0CCh,0CCh
.text ends
end
