.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN19CTaskSimpleCarDriveD2Ev:near
extern _ZTV27CTaskSimpleCarSetTempAction:byte
public _ZN27CTaskSimpleCarSetTempActionD2Ev
.text segment byte public use32 'CODE'
_ZN27CTaskSimpleCarSetTempActionD2Ev:
mov dword ptr [ecx], offset _ZTV27CTaskSimpleCarSetTempAction
jmp near ptr _ZN19CTaskSimpleCarDriveD2Ev
db 090h,090h,090h,090h,090h
.text ends
end
