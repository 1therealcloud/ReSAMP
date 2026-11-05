.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern sub_820ce6:near
public sub_820db8
.text segment byte public use32 'CODE'
sub_820db8:
jmp near ptr sub_820ce6
.text ends
end
