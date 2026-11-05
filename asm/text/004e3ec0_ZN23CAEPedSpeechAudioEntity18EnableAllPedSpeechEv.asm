.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN23CAEPedSpeechAudioEntity20s_bAllSpeechDisabledE:byte
public _ZN23CAEPedSpeechAudioEntity18EnableAllPedSpeechEv
.text segment byte public use32 'CODE'
_ZN23CAEPedSpeechAudioEntity18EnableAllPedSpeechEv:
mov byte ptr ds:[_ZN23CAEPedSpeechAudioEntity20s_bAllSpeechDisabledE], 0
ret
db 090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
