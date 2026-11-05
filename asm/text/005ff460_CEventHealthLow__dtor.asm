.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN22CEventEditableResponseD2Ev:near
extern __vt__CEventHealthLow:byte
public CEventHealthLow__dtor
.text segment byte public use32 'CODE'
CEventHealthLow__dtor:
mov dword ptr [ecx], offset __vt__CEventHealthLow
jmp near ptr _ZN22CEventEditableResponseD2Ev
db 090h,090h,090h,090h,090h
.text ends
end
