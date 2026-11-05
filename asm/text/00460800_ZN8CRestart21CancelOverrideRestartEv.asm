.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN8CRestart16bOverrideRestartE:byte
public _ZN8CRestart21CancelOverrideRestartEv
.text segment byte public use32 'CODE'
_ZN8CRestart21CancelOverrideRestartEv:
mov byte ptr ds:[_ZN8CRestart16bOverrideRestartE], 0
ret
db 090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
