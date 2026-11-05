.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern __unlockexit_1:near
public sub_821d18
.text segment byte public use32 'CODE'
sub_821d18:
call near ptr __unlockexit_1
ret
.text ends
end
