.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern strncmp:near
public j__strncmp
.text segment byte public use32 'CODE'
j__strncmp:
jmp near ptr strncmp
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
