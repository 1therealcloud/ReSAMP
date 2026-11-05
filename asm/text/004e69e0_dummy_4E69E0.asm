.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN23CAEPedSpeechAudioEntity22CanPedSayGlobalContextEs:near
public dummy_4E69E0
.text segment byte public use32 'CODE'
dummy_4E69E0:
push 0A9h
call near ptr _ZN23CAEPedSpeechAudioEntity22CanPedSayGlobalContextEs
ret
db 090h,090h,090h,090h,090h
.text ends
end
