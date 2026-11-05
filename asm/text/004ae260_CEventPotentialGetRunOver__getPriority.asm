.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public CEventPotentialGetRunOver__getPriority
.text segment byte public use32 'CODE'
CEventPotentialGetRunOver__getPriority:
mov eax, 033h
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
