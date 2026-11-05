.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN16CTaskSimpleClimb16ms_VaultColModelE:byte
extern _ZN9CColModelD2Ev:near
public unknown_libname_199
.text segment byte public use32 'CODE'
unknown_libname_199:
mov ecx, offset _ZN16CTaskSimpleClimb16ms_VaultColModelE
jmp near ptr _ZN9CColModelD2Ev
db 090h,090h,090h,090h,090h,090h
.text ends
end
