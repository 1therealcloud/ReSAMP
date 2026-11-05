.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN23CAEPedSpeechAudioEntity16s_PedSpeechSlotsE:byte
extern unk_b61404:byte
extern unk_b61408:byte
extern unk_b61c51:byte
public sub_4e37f0
public loc_4e3800
public loc_4e3818
public loc_4e3823
public loc_4e382d
.text segment byte public use32 'CODE'
sub_4e37f0:
push edi
or edi, 0FFFFFFFFh
xor ecx, ecx
jmp short loc_4e3800
db 08Dh,0A4h,024h,00h,00h,00h,00h ; lea esp, [esp]
nop
loc_4e3800:
movsx eax, cx
imul eax, eax, 01Ch
cmp word ptr [eax + _ZN23CAEPedSpeechAudioEntity16s_PedSpeechSlotsE], 0
jne short loc_4e3818
cmp di, -1
jne short loc_4e3823
mov edi, ecx
loc_4e3818:
inc ecx
cmp cx, 5
jl short loc_4e3800
xor al, al
pop edi
ret
loc_4e3823:
cmp cx, -1
jne short loc_4e382d
xor al, al
pop edi
ret
loc_4e382d:
push esi
movsx edx, di
movsx esi, cx
imul edx, edx, 01Ch
imul esi, esi, 01Ch
mov al, 1
mov byte ptr [edx + unk_b61c51], al
mov byte ptr [esi + unk_b61c51], al
mov word ptr [edx + _ZN23CAEPedSpeechAudioEntity16s_PedSpeechSlotsE], 4
mov word ptr [esi + _ZN23CAEPedSpeechAudioEntity16s_PedSpeechSlotsE], 4
pop esi
mov word ptr ds:[unk_b61408], di
mov word ptr ds:[unk_b61404], cx
pop edi
ret
db 090h,090h,090h,090h,090h
.text ends
end
