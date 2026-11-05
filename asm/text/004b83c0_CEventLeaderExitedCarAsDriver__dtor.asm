.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN22CEventEditableResponseD2Ev:near
extern __vt__CEventLeaderExitedCarAsDriver:byte
public CEventLeaderExitedCarAsDriver__dtor
.text segment byte public use32 'CODE'
CEventLeaderExitedCarAsDriver__dtor:
mov dword ptr [ecx], offset __vt__CEventLeaderExitedCarAsDriver
jmp near ptr _ZN22CEventEditableResponseD2Ev
db 090h,090h,090h,090h,090h
.text ends
end
