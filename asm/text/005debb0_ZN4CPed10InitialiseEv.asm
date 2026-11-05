.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN13CCarEnterExit34SetAnimOffsetForEnterOrExitVehicleEv:near
extern _ZN8CPedType10InitialiseEv:near
public _ZN4CPed10InitialiseEv
.text segment byte public use32 'CODE'
_ZN4CPed10InitialiseEv:
call near ptr _ZN8CPedType10InitialiseEv
jmp near ptr _ZN13CCarEnterExit34SetAnimOffsetForEnterOrExitVehicleEv
db 090h,090h,090h,090h,090h,090h
.text ends
end
