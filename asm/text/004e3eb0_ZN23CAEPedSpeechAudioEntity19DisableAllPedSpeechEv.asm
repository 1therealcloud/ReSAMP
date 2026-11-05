.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN23CAEPedSpeechAudioEntity20s_bAllSpeechDisabledE:byte
public _ZN23CAEPedSpeechAudioEntity19DisableAllPedSpeechEv
.text segment byte public use32 'CODE'
_ZN23CAEPedSpeechAudioEntity19DisableAllPedSpeechEv:
mov byte ptr ds:[_ZN23CAEPedSpeechAudioEntity20s_bAllSpeechDisabledE], 1
ret
db 090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
