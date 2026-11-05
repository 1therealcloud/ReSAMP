.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN23CAEPedSpeechAudioEntity16s_PedSpeechSlotsE:byte
extern unk_b61408:byte
extern unk_b61c52:byte
public sub_4e3870
public loc_4e3872
public loc_4e388c
public loc_4e3895
.text segment byte public use32 'CODE'
sub_4e3870:
xor eax, eax
loc_4e3872:
movsx ecx, ax
imul ecx, ecx, 01Ch
cmp word ptr [ecx + _ZN23CAEPedSpeechAudioEntity16s_PedSpeechSlotsE], 0
je short loc_4e388c
inc eax
db 066h,03Dh,05h,00h ; cmp ax, 5
jl short loc_4e3872
xor al, al
ret
loc_4e388c:
db 066h,03Dh,0FFh,0FFh ; cmp ax, 0xffff
jne short loc_4e3895
xor al, al
ret
loc_4e3895:
movsx ecx, ax
imul ecx, ecx, 01Ch
mov word ptr ds:[unk_b61408], ax
mov byte ptr [ecx + unk_b61c52], 1
mov word ptr [ecx + _ZN23CAEPedSpeechAudioEntity16s_PedSpeechSlotsE], 4
mov al, 1
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
