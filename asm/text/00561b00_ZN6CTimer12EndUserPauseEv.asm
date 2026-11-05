.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN6CTimer11m_UserPauseE:byte
public _ZN6CTimer12EndUserPauseEv
.text segment byte public use32 'CODE'
_ZN6CTimer12EndUserPauseEv:
mov byte ptr ds:[_ZN6CTimer11m_UserPauseE], 0
ret
db 090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
