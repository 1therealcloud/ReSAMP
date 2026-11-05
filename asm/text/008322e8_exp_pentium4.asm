.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public __exp_pentium4
.text segment byte public use32 'CODE'
__exp_pentium4:
movlpd xmm0, qword ptr [esp + 4]
.text ends
end
