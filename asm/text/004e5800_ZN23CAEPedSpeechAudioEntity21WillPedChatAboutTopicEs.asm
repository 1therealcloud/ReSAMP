.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN23CAEPedSpeechAudioEntity22CanPedSayGlobalContextEs:near
public _ZN23CAEPedSpeechAudioEntity21WillPedChatAboutTopicEs
public loc_4e5811
public loc_4e581f
public loc_4e582d
public loc_4e583b
public loc_4e5849
public loc_4e5857
public loc_4e5865
public loc_4e5873
public loc_4e5881
public loc_4e5886
public loc_4e588c
.text segment byte public use32 'CODE'
_ZN23CAEPedSpeechAudioEntity21WillPedChatAboutTopicEs:
movsx eax, word ptr [esp + 4]
cmp eax, 9
db 077h,07Ch ; ja 0x4e5886
db 0FFh,024h,085h ; jmp dword ptr [eax*4 + 0x4e588c]
dd offset loc_4e588c
loc_4e5811:
mov eax, 030h
mov dword ptr [esp + 4], eax
jmp near ptr _ZN23CAEPedSpeechAudioEntity22CanPedSayGlobalContextEs
loc_4e581f:
mov eax, 031h
mov dword ptr [esp + 4], eax
jmp near ptr _ZN23CAEPedSpeechAudioEntity22CanPedSayGlobalContextEs
loc_4e582d:
mov eax, 032h
mov dword ptr [esp + 4], eax
jmp near ptr _ZN23CAEPedSpeechAudioEntity22CanPedSayGlobalContextEs
loc_4e583b:
mov eax, 033h
mov dword ptr [esp + 4], eax
jmp near ptr _ZN23CAEPedSpeechAudioEntity22CanPedSayGlobalContextEs
loc_4e5849:
mov eax, 034h
mov dword ptr [esp + 4], eax
jmp near ptr _ZN23CAEPedSpeechAudioEntity22CanPedSayGlobalContextEs
loc_4e5857:
mov eax, 035h
mov dword ptr [esp + 4], eax
jmp near ptr _ZN23CAEPedSpeechAudioEntity22CanPedSayGlobalContextEs
loc_4e5865:
mov eax, 036h
mov dword ptr [esp + 4], eax
jmp near ptr _ZN23CAEPedSpeechAudioEntity22CanPedSayGlobalContextEs
loc_4e5873:
mov eax, 037h
mov dword ptr [esp + 4], eax
jmp near ptr _ZN23CAEPedSpeechAudioEntity22CanPedSayGlobalContextEs
loc_4e5881:
mov al, 1
ret 4
loc_4e5886:
xor al, al
ret 4
nop
loc_4e588c:
dd offset loc_4e5811
dd offset loc_4e581f
dd offset loc_4e582d
dd offset loc_4e583b
dd offset loc_4e5849
dd offset loc_4e5857
dd offset loc_4e5865
dd offset loc_4e5873
dd offset loc_4e5881
dd offset loc_4e5881
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
.text ends
end
