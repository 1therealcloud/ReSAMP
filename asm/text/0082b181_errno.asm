.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern __getptd:near
public __errno
.text segment byte public use32 'CODE'
__errno:
call near ptr __getptd
add eax, 8
ret
.text ends
end
