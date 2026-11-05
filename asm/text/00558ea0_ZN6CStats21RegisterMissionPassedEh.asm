.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN6CStats21TimesMissionAttemptedE:byte
public _ZN6CStats21RegisterMissionPassedEh
.text segment byte public use32 'CODE'
_ZN6CStats21RegisterMissionPassedEh:
movzx eax, byte ptr [esp + 4]
mov dword ptr [eax*4 + _ZN6CStats21TimesMissionAttemptedE], 0FFFFFFFFh
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
