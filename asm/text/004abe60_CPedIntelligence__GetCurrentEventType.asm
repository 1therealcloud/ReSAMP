.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern sub_4b8cc0:near
public CPedIntelligence__GetCurrentEventType
.text segment byte public use32 'CODE'
CPedIntelligence__GetCurrentEventType:
add ecx, 034h
jmp near ptr sub_4b8cc0
db 090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
