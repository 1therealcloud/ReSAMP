.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN12CPatrolRouteD2Ev:near
extern _ZN29CTaskComplexFollowPatrolRoute14ms_patrolRouteE:byte
public unknown_libname_196
.text segment byte public use32 'CODE'
unknown_libname_196:
mov ecx, offset _ZN29CTaskComplexFollowPatrolRoute14ms_patrolRouteE
jmp near ptr _ZN12CPatrolRouteD2Ev
db 090h,090h,090h,090h,090h,090h
.text ends
end
