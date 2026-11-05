.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public CEventPotentialWalkIntoVehicle__getPriority
.text segment byte public use32 'CODE'
CEventPotentialWalkIntoVehicle__getPriority:
mov eax, 01Dh
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
