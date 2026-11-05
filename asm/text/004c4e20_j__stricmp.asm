.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern strcasecmp:near
public j__stricmp
.text segment byte public use32 'CODE'
j__stricmp:
jmp near ptr strcasecmp
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
