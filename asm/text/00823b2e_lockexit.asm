.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern __lock:near
public __lockexit
.text segment byte public use32 'CODE'
__lockexit:
push 8
call near ptr __lock
pop ecx
ret
.text ends
end
