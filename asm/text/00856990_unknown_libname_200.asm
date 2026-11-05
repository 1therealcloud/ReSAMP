.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN16CTaskSimpleClimb19ms_FindEdgeColModelE:byte
extern _ZN9CColModelD2Ev:near
public unknown_libname_200
.text segment byte public use32 'CODE'
unknown_libname_200:
mov ecx, offset _ZN16CTaskSimpleClimb19ms_FindEdgeColModelE
jmp near ptr _ZN9CColModelD2Ev
db 090h,090h,090h,090h,090h,090h
.text ends
end
