.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern __imp__CreateSemaphoreA@16:byte
public fuckoff
.text segment byte public use32 'CODE'
fuckoff:
push 0
push 1
push 1
push 0
call dword ptr ds:[__imp__CreateSemaphoreA@16]
ret
db 090h
.text ends
end
