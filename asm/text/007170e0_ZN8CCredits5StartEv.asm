.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN6CTimer22m_snTimeInMillisecondsE:byte
extern _ZN8CCredits13bCreditsGoingE:byte
extern _ZN8CCredits16CreditsStartTimeE:byte
public _ZN8CCredits5StartEv
.text segment byte public use32 'CODE'
_ZN8CCredits5StartEv:
mov eax, dword ptr ds:[_ZN6CTimer22m_snTimeInMillisecondsE]
mov byte ptr ds:[_ZN8CCredits13bCreditsGoingE], 1
mov dword ptr ds:[_ZN8CCredits16CreditsStartTimeE], eax
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
