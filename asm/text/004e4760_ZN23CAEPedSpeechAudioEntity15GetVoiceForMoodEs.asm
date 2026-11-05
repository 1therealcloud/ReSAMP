.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN15CAEAudioUtility22GetRandomNumberInRangeEii:near
public _ZN23CAEPedSpeechAudioEntity15GetVoiceForMoodEs
public loc_4e477d
public loc_4e4783
public loc_4e4789
public loc_4e478f
public loc_4e4795
public loc_4e479b
public loc_4e47a1
public loc_4e47a7
public loc_4e47ad
public loc_4e47b0
public loc_4e47b4
.text segment byte public use32 'CODE'
_ZN23CAEPedSpeechAudioEntity15GetVoiceForMoodEs:
push 1
push 0
call near ptr _ZN15CAEAudioUtility22GetRandomNumberInRangeEii
movsx ecx, word ptr [esp + 0Ch]
add esp, 8
cmp ecx, 9
db 077h,037h ; ja 0x4e47ad
db 0FFh,024h,08Dh ; jmp dword ptr [ecx*4 + 0x4e47b4]
dd offset loc_4e47b4
loc_4e477d:
add eax, 2
ret 4
loc_4e4783:
add eax, 4
ret 4
loc_4e4789:
add eax, 6
ret 4
loc_4e478f:
add eax, 8
ret 4
loc_4e4795:
add eax, 0Ch
ret 4
loc_4e479b:
add eax, 0Eh
ret 4
loc_4e47a1:
add eax, 010h
ret 4
loc_4e47a7:
add eax, 012h
ret 4
loc_4e47ad:
add eax, 0Ah
loc_4e47b0:
ret 4
nop
loc_4e47b4:
dd offset loc_4e47b0
dd offset loc_4e477d
dd offset loc_4e4783
dd offset loc_4e4789
dd offset loc_4e478f
dd offset loc_4e47ad
dd offset loc_4e4795
dd offset loc_4e479b
dd offset loc_4e47a1
dd offset loc_4e47a7
nop
nop
nop
nop
.text ends
end
