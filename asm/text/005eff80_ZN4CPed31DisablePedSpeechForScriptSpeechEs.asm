.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN23CAEPedSpeechAudioEntity31DisablePedSpeechForScriptSpeechEs:near
public _ZN4CPed31DisablePedSpeechForScriptSpeechEs
.text segment byte public use32 'CODE'
_ZN4CPed31DisablePedSpeechForScriptSpeechEs:
add ecx, 0294h
jmp near ptr _ZN23CAEPedSpeechAudioEntity31DisablePedSpeechForScriptSpeechEs
db 090h,090h,090h,090h,090h
.text ends
end
