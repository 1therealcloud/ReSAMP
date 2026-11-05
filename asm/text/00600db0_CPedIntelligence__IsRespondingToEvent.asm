.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern sub_4b8b90:near
public CPedIntelligence__IsRespondingToEvent
.text segment byte public use32 'CODE'
CPedIntelligence__IsRespondingToEvent:
add ecx, 038h
jmp near ptr sub_4b8b90
db 090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
