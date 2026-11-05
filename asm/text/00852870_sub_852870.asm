.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN12CPatrolRouteC2Ev:near
extern _ZN29CTaskComplexFollowPatrolRoute14ms_patrolRouteE:byte
extern _atexit:near
extern unknown_libname_196:near
public sub_852870
.text segment byte public use32 'CODE'
sub_852870:
mov ecx, offset _ZN29CTaskComplexFollowPatrolRoute14ms_patrolRouteE
call near ptr _ZN12CPatrolRouteC2Ev
push offset unknown_libname_196
call near ptr _atexit
pop ecx
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
