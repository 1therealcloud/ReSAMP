.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN7CReplay4ModeE:byte
public _replayNotInProgress
.text segment byte public use32 'CODE'
_replayNotInProgress:
cmp byte ptr ds:[_ZN7CReplay4ModeE], 1
setne al
ret
db 090h,090h,090h,090h,090h
.text ends
end
