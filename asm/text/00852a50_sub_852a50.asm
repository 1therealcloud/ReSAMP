.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN16CTaskSimpleClimb16ms_VaultColModelE:byte
extern _ZN9CColModelC2Ev:near
extern _atexit:near
extern unknown_libname_199:near
public sub_852a50
.text segment byte public use32 'CODE'
sub_852a50:
mov ecx, offset _ZN16CTaskSimpleClimb16ms_VaultColModelE
call near ptr _ZN9CColModelC2Ev
push offset unknown_libname_199
call near ptr _atexit
pop ecx
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
