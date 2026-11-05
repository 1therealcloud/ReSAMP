.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern sub_4e3fb0:near
public _ZN23CAEPedSpeechAudioEntity31DisablePedSpeechForScriptSpeechEs
public loc_4e571e
.text segment byte public use32 'CODE'
_ZN23CAEPedSpeechAudioEntity31DisablePedSpeechForScriptSpeechEs:
mov al, byte ptr [ecx + 090h]
test al, al
je short loc_4e571e
cmp word ptr [esp + 4], 0
mov byte ptr [ecx + 09Ah], 1
je short loc_4e571e
call near ptr sub_4e3fb0
loc_4e571e:
ret 4
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
