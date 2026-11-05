.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _ZN23CAEPedSpeechAudioEntity16GetNextMoodToUseEs
public loc_4e4711
public loc_4e4718
public loc_4e471e
public loc_4e4725
public loc_4e472c
.text segment byte public use32 'CODE'
_ZN23CAEPedSpeechAudioEntity16GetNextMoodToUseEs:
movsx eax, word ptr [esp + 4]
cmp eax, 9
db 077h,01Bh ; ja 0x4e4725
db 0FFh,024h,085h,02Ch,047h,04Eh,00h ; jmp dword ptr [eax*4 + 0x4e472c]
loc_4e4711:
mov ax, 1
ret 4
loc_4e4718:
xor ax, ax
ret 4
loc_4e471e:
mov ax, 4
ret 4
loc_4e4725:
mov ax, 5
ret 4
loc_4e472c:
dd offset loc_4e4711
db 025h,047h,04Eh,00h,025h,047h,04Eh,00h,025h,047h,04Eh,00h,025h,047h,04Eh,00h
db 025h,047h,04Eh,00h,018h,047h,04Eh,00h,011h,047h,04Eh,00h,01Eh,047h,04Eh,00h
db 025h,047h,04Eh,00h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
