.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern __getptd:near
public ___fpecode
.text segment byte public use32 'CODE'
___fpecode:
call near ptr __getptd
add eax, 05Ch
ret
.text ends
end
