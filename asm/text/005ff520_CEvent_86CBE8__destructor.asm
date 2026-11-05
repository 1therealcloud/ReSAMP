.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN22CEventEditableResponseD2Ev:near
extern _vmt_CEvent_86CBE8:byte
public _CEvent_86CBE8__destructor
.text segment byte public use32 'CODE'
_CEvent_86CBE8__destructor:
mov dword ptr [ecx], offset _vmt_CEvent_86CBE8
jmp near ptr _ZN22CEventEditableResponseD2Ev
db 090h,090h,090h,090h,090h
.text ends
end
