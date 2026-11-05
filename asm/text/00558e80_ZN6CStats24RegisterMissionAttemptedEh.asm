.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN6CStats21TimesMissionAttemptedE:byte
public _ZN6CStats24RegisterMissionAttemptedEh
public loc_558e99
.text segment byte public use32 'CODE'
_ZN6CStats24RegisterMissionAttemptedEh:
movzx eax, byte ptr [esp + 4]
mov ecx, dword ptr [eax*4 + _ZN6CStats21TimesMissionAttemptedE]
cmp ecx, -1
je short loc_558e99
inc ecx
mov dword ptr [eax*4 + _ZN6CStats21TimesMissionAttemptedE], ecx
loc_558e99:
ret
db 090h,090h,090h,090h,090h,090h
.text ends
end
