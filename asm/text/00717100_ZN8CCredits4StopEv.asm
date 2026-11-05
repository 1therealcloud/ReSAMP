.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN8CCredits13bCreditsGoingE:byte
public _ZN8CCredits4StopEv
.text segment byte public use32 'CODE'
_ZN8CCredits4StopEv:
mov byte ptr ds:[_ZN8CCredits13bCreditsGoingE], 0
ret
db 090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
