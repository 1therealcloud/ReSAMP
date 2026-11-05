.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN14CTempColModels15ms_colModelPed1E:byte
extern _ZN9CColModelC2Ev:near
extern _atexit:near
extern unknown_libname_141:near
public sub_8494c0
.text segment byte public use32 'CODE'
sub_8494c0:
mov ecx, offset _ZN14CTempColModels15ms_colModelPed1E
call near ptr _ZN9CColModelC2Ev
push offset unknown_libname_141
call near ptr _atexit
pop ecx
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
