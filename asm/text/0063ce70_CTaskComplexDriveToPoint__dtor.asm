.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN20CTaskComplexCarDriveD2Ev:near
extern __vt__CTaskComplexDriveToPoint:byte
public CTaskComplexDriveToPoint__dtor
.text segment byte public use32 'CODE'
CTaskComplexDriveToPoint__dtor:
mov dword ptr [ecx], offset __vt__CTaskComplexDriveToPoint
jmp near ptr _ZN20CTaskComplexCarDriveD2Ev
db 090h,090h,090h,090h,090h
.text ends
end
