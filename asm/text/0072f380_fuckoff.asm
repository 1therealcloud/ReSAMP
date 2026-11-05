.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern __imp_CreateSemaphoreA:byte
public fuckoff
.text segment byte public use32 'CODE'
fuckoff:
push 0
push 1
push 1
push 0
call dword ptr ds:[__imp_CreateSemaphoreA]
ret
db 090h
.text ends
end
