.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern CPedTaskAssignment__dtor:near
extern _ZN22CPedScriptedTaskRecord16ms_scriptedTasksE:byte
extern _ZN26CPedScriptedTaskRecordDataC2Ev:near
extern __vector_constructor:near
extern _atexit:near
extern sub_8568b0:near
public sub_851680
.text segment byte public use32 'CODE'
sub_851680:
push offset CPedTaskAssignment__dtor
push offset _ZN26CPedScriptedTaskRecordDataC2Ev
push 080h
push 014h
push offset _ZN22CPedScriptedTaskRecord16ms_scriptedTasksE
call near ptr __vector_constructor
push offset sub_8568b0
call near ptr _atexit
pop ecx
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
