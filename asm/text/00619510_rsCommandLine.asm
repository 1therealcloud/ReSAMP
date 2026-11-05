.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _Z14RsEventHandler7RsEventPv:near
public _rsCommandLine
.text segment byte public use32 'CODE'
_rsCommandLine:
push eax
push 2
call near ptr _Z14RsEventHandler7RsEventPv
add esp, 8
mov eax, 1
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
