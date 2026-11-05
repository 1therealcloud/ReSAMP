.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN16CTaskSimpleClimb16ms_ClimbColModelE:byte
extern _ZN16CTaskSimpleClimb16ms_VaultColModelE:byte
extern _ZN16CTaskSimpleClimb18ms_StandupColModelE:byte
extern _ZN16CTaskSimpleClimb19ms_FindEdgeColModelE:byte
extern _ZN9CColModel22RemoveCollisionVolumesEv:near
public _ZN16CTaskSimpleClimb8ShutdownEv
.text segment byte public use32 'CODE'
_ZN16CTaskSimpleClimb8ShutdownEv:
mov ecx, offset _ZN16CTaskSimpleClimb16ms_ClimbColModelE
call near ptr _ZN9CColModel22RemoveCollisionVolumesEv
mov ecx, offset _ZN16CTaskSimpleClimb18ms_StandupColModelE
call near ptr _ZN9CColModel22RemoveCollisionVolumesEv
mov ecx, offset _ZN16CTaskSimpleClimb16ms_VaultColModelE
call near ptr _ZN9CColModel22RemoveCollisionVolumesEv
mov ecx, offset _ZN16CTaskSimpleClimb19ms_FindEdgeColModelE
jmp near ptr _ZN9CColModel22RemoveCollisionVolumesEv
db 090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
