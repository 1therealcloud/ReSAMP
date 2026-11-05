.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN6CTimer11m_CodePauseE:byte
extern _ZN6CTimer11m_UserPauseE:byte
public _ZN22CAEFrontendAudioEntity22IsRadioTuneSoundActiveEv
public loc_4dd499
.text segment byte public use32 'CODE'
_ZN22CAEFrontendAudioEntity22IsRadioTuneSoundActiveEv:
mov al, byte ptr ds:[_ZN6CTimer11m_UserPauseE]
test al, al
jne short loc_4dd499
mov al, byte ptr ds:[_ZN6CTimer11m_CodePauseE]
test al, al
jne short loc_4dd499
mov al, byte ptr [ecx + 0124h]
ret
loc_4dd499:
mov al, byte ptr [ecx + 01CCh]
ret
.text ends
end
