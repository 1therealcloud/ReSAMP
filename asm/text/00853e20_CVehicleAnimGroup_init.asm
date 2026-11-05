.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _CAnimGroup__constructor:near
extern _CAnimGroup__destructor:near
extern _ZN21CVehicleAnimGroupData19m_vehicleAnimGroupsE:byte
extern __vector_constructor:near
extern _atexit:near
extern sub_856a60:near
public CVehicleAnimGroup_init
.text segment byte public use32 'CODE'
CVehicleAnimGroup_init:
push offset _CAnimGroup__destructor
push offset _CAnimGroup__constructor
push 01Eh
push 094h
push offset _ZN21CVehicleAnimGroupData19m_vehicleAnimGroupsE
call near ptr __vector_constructor
push offset sub_856a60
call near ptr _atexit
pop ecx
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
