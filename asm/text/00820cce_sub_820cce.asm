.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern __imp__LocalAlloc@8:byte
public sub_820cce
.text segment byte public use32 'CODE'
sub_820cce:
push dword ptr [esp + 4]
push 040h
call dword ptr ds:[__imp__LocalAlloc@8]
ret
.text ends
end
