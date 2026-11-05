.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN22CEventEditableResponseC2Ev:near
extern __vt__CEventLeaderExitedCarAsDriver:byte
public CEventLeaderExitedCarAsDriver__ctor
.text segment byte public use32 'CODE'
CEventLeaderExitedCarAsDriver__ctor:
push esi
mov esi, ecx
call near ptr _ZN22CEventEditableResponseC2Ev
mov dword ptr [esi], offset __vt__CEventLeaderExitedCarAsDriver
mov eax, esi
pop esi
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
