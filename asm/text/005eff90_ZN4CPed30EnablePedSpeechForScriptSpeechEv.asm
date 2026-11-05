.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN23CAEPedSpeechAudioEntity30EnablePedSpeechForScriptSpeechEv:near
public _ZN4CPed30EnablePedSpeechForScriptSpeechEv
.text segment byte public use32 'CODE'
_ZN4CPed30EnablePedSpeechForScriptSpeechEv:
add ecx, 0294h
jmp near ptr _ZN23CAEPedSpeechAudioEntity30EnablePedSpeechForScriptSpeechEv
db 090h,090h,090h,090h,090h
.text ends
end
