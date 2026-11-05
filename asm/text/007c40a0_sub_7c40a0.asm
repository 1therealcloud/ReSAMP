.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public sub_7c40a0
.text segment byte public use32 'CODE'
sub_7c40a0:
pf2id mm1, mm0
pi2fd mm1, mm1
pfsub mm0, mm1
punpckldq mm0, mm1
ret
.text ends
end
