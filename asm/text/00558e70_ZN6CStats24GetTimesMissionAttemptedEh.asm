.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN6CStats21TimesMissionAttemptedE:byte
public _ZN6CStats24GetTimesMissionAttemptedEh
.text segment byte public use32 'CODE'
_ZN6CStats24GetTimesMissionAttemptedEh:
movzx eax, byte ptr [esp + 4]
mov al, byte ptr [eax*4 + _ZN6CStats21TimesMissionAttemptedE]
ret
db 090h,090h,090h
.text ends
end
