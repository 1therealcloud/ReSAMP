.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN23CAEPedSpeechAudioEntity16s_PedSpeechSlotsE:byte
extern _ZN23CAEPedSpeechAudioEntity30s_bPlayerConversationHappeningE:byte
extern unk_b61400:byte
extern unk_b61408:byte
extern unk_b61c3c:byte
extern unk_b61c40:byte
extern unk_b61c44:byte
extern unk_b61c46:byte
extern unk_b61c48:byte
extern unk_b61c4c:byte
extern unk_b61c4e:byte
extern unk_b61c50:byte
extern unk_b61c51:byte
extern unk_b61c52:byte
public sub_4e3960
public loc_4e3994
public loc_4e39db
public loc_4e39ef
public loc_4e39f5
.text segment byte public use32 'CODE'
sub_4e3960:
mov al, byte ptr ds:[_ZN23CAEPedSpeechAudioEntity30s_bPlayerConversationHappeningE]
xor ecx, ecx
db 03Ah,0C1h ; cmp al, cl
je near ptr loc_4e39f5
mov ax, word ptr ds:[unk_b61408]
cmp ax, cx
jl short loc_4e39ef
movsx eax, ax
imul eax, eax, 01Ch
movsx edx, word ptr [eax + _ZN23CAEPedSpeechAudioEntity16s_PedSpeechSlotsE]
push esi
or esi, 0FFFFFFFFh
cmp edx, ecx
je short loc_4e3994
cmp edx, 4
jne short loc_4e39db
loc_4e3994:
mov word ptr [eax + _ZN23CAEPedSpeechAudioEntity16s_PedSpeechSlotsE], cx
mov dword ptr [eax + unk_b61c3c], ecx
mov dword ptr [eax + unk_b61c40], ecx
mov word ptr [eax + unk_b61c44], si
mov word ptr [eax + unk_b61c46], si
mov dword ptr [eax + unk_b61c48], ecx
mov word ptr [eax + unk_b61c4c], si
mov word ptr [eax + unk_b61c4e], si
mov byte ptr [eax + unk_b61c51], cl
mov byte ptr [eax + unk_b61c52], cl
mov byte ptr [eax + unk_b61c50], cl
loc_4e39db:
mov word ptr ds:[unk_b61408], si
mov byte ptr [eax + unk_b61c52], cl
mov dword ptr ds:[unk_b61400], ecx
pop esi
loc_4e39ef:
mov byte ptr ds:[_ZN23CAEPedSpeechAudioEntity30s_bPlayerConversationHappeningE], cl
loc_4e39f5:
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
