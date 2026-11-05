.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern __getptd:near
public ___doserrno
.text segment byte public use32 'CODE'
___doserrno:
call near ptr __getptd
add eax, 0Ch
ret
.text ends
end
