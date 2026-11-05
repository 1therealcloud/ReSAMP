.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern CPedTaskAssignment__dtor:near
extern _ZN22CPedScriptedTaskRecord16ms_scriptedTasksE:byte
extern __vector_destructor:near
public sub_8568b0
.text segment byte public use32 'CODE'
sub_8568b0:
push offset CPedTaskAssignment__dtor
push 080h
push 014h
push offset _ZN22CPedScriptedTaskRecord16ms_scriptedTasksE
call near ptr __vector_destructor
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
