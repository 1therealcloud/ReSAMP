.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _atol:near
public atoi
.text segment byte public use32 'CODE'
atoi:
jmp near ptr _atol
.text ends
end
