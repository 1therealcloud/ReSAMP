.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN16CTaskSimpleClimb18ms_StandupColModelE:byte
extern _ZN9CColModelC2Ev:near
extern _atexit:near
extern unknown_libname_198:near
public sub_852a30
.text segment byte public use32 'CODE'
sub_852a30:
mov ecx, offset _ZN16CTaskSimpleClimb18ms_StandupColModelE
call near ptr _ZN9CColModelC2Ev
push offset unknown_libname_198
call near ptr _atexit
pop ecx
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
