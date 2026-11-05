.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern ModelCarsData__constructor:near
extern _atexit:near
extern sub_8562a0:near
extern vehicleModels:byte
public vehicleModels_int
.text segment byte public use32 'CODE'
vehicleModels_int:
mov ecx, offset vehicleModels
call near ptr ModelCarsData__constructor
push offset sub_8562a0
call near ptr _atexit
pop ecx
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
