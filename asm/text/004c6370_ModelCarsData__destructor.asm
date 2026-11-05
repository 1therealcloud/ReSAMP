.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN17CVehicleModelInfoD2Ev:near
extern __vector_destructor:near
public ModelCarsData__destructor
.text segment byte public use32 'CODE'
ModelCarsData__destructor:
push offset _ZN17CVehicleModelInfoD2Ev
push 0D4h
push 0308h
add ecx, 4
push ecx
call near ptr __vector_destructor
ret
db 090h,090h,090h,090h,090h,090h,090h
.text ends
end
