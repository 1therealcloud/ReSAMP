.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _ZN23CAEPedSpeechAudioEntity37IsGlobalContextImportantForWidescreenEs
public loc_4e46dc
.text segment byte public use32 'CODE'
_ZN23CAEPedSpeechAudioEntity37IsGlobalContextImportantForWidescreenEs:
mov ax, word ptr [ecx + 092h]
db 066h,03Dh,04h,00h ; cmp ax, 4
je short loc_4e46dc
db 066h,03Dh,02h,00h ; cmp ax, 2
je short loc_4e46dc
movsx eax, word ptr [esp + 4]
sub eax, 0Dh
je short loc_4e46dc
sub eax, 2
je short loc_4e46dc
sub eax, 065h
je short loc_4e46dc
xor al, al
ret 4
loc_4e46dc:
mov al, 1
ret 4
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
