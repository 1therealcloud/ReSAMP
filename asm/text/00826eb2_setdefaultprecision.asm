.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern __controlfp:near
public __setdefaultprecision
.text segment byte public use32 'CODE'
__setdefaultprecision:
push 030000h
push 010000h
call near ptr __controlfp
pop ecx
pop ecx
ret
.text ends
end
