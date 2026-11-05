.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _ZN23CAEPedSpeechAudioEntity30EnablePedSpeechForScriptSpeechEv
public loc_4e3fa1
.text segment byte public use32 'CODE'
_ZN23CAEPedSpeechAudioEntity30EnablePedSpeechForScriptSpeechEv:
mov al, byte ptr [ecx + 090h]
test al, al
je short loc_4e3fa1
mov byte ptr [ecx + 09Ah], 0
loc_4e3fa1:
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
