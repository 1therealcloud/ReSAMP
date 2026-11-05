.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public CAutomobile__GetAllWheelsOffGround
.text segment byte public use32 'CODE'
CAutomobile__GetAllWheelsOffGround:
mov al, byte ptr [ecx + 0961h]
test al, al
sete al
ret
db 090h,090h,090h,090h
.text ends
end
