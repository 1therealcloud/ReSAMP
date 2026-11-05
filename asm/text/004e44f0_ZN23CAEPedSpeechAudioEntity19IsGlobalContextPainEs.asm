.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _ZN23CAEPedSpeechAudioEntity19IsGlobalContextPainEs
public loc_4e4506
.text segment byte public use32 'CODE'
_ZN23CAEPedSpeechAudioEntity19IsGlobalContextPainEs:
mov ax, word ptr [esp + 4]
cmp ax, 0153h
jle short loc_4e4506
cmp ax, 0167h
jge short loc_4e4506
mov al, 1
ret 4
loc_4e4506:
xor al, al
ret 4
db 090h,090h,090h,090h,090h
.text ends
end
