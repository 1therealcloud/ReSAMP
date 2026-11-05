.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern dummy_4B8CA0:near
public CPedIntelligence__GetCurrentEvent
.text segment byte public use32 'CODE'
CPedIntelligence__GetCurrentEvent:
add ecx, 038h
jmp near ptr dummy_4B8CA0
db 090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
