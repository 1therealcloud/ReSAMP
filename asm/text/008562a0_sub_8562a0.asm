.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern ModelCarsData__destructor:near
extern vehicleModels:byte
public sub_8562a0
.text segment byte public use32 'CODE'
sub_8562a0:
mov ecx, offset vehicleModels
jmp near ptr ModelCarsData__destructor
db 090h,090h,090h,090h,090h,090h
.text ends
end
