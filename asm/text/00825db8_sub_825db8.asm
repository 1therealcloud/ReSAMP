.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_8e37ea:byte
extern unknown_libname_87:near
public sub_825db8
public loc_825dbd
.text segment byte public use32 'CODE'
sub_825db8:
mov edx, offset unk_8e37ea
loc_825dbd:
jmp near ptr unknown_libname_87
.text ends
end
