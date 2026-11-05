.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _ZN23CAEPedSpeechAudioEntity15EnablePedSpeechEv
public loc_4e3f81
.text segment byte public use32 'CODE'
_ZN23CAEPedSpeechAudioEntity15EnablePedSpeechEv:
mov al, byte ptr [ecx + 090h]
test al, al
je short loc_4e3f81
mov byte ptr [ecx + 099h], 0
loc_4e3f81:
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
