.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN7CReplay14bReplayEnabledE:byte
public _ZN7CReplay14DisableReplaysEv
.text segment byte public use32 'CODE'
_ZN7CReplay14DisableReplaysEv:
mov byte ptr ds:[_ZN7CReplay14bReplayEnabledE], 0
ret
db 090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
