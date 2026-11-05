.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN15CTaskSimpleAnim13MakeAbortableEP4CPediPK6CEvent:near
public _ZN29CTaskSimplePlayHandSignalAnim13MakeAbortableEP4CPediPK6CEvent
.text segment byte public use32 'CODE'
_ZN29CTaskSimplePlayHandSignalAnim13MakeAbortableEP4CPediPK6CEvent:
jmp near ptr _ZN15CTaskSimpleAnim13MakeAbortableEP4CPediPK6CEvent
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
