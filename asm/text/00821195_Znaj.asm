.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _Znwj:near
public _Znaj
.text segment byte public use32 'CODE'
_Znaj:
jmp near ptr _Znwj
.text ends
end
