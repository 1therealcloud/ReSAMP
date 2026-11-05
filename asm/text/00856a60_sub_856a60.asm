.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _CAnimGroup__destructor:near
extern _ZN21CVehicleAnimGroupData19m_vehicleAnimGroupsE:byte
extern __vector_destructor:near
public sub_856a60
.text segment byte public use32 'CODE'
sub_856a60:
push offset _CAnimGroup__destructor
push 01Eh
push 094h
push offset _ZN21CVehicleAnimGroupData19m_vehicleAnimGroupsE
call near ptr __vector_destructor
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
