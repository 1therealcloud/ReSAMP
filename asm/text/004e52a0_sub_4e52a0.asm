.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN23CAEPedSpeechAudioEntity16s_PedSpeechSlotsE:byte
extern _ZN23CAEPedSpeechAudioEntity27s_bPedConversationHappeningE:byte
extern sub_4e3fb0:near
extern unk_b61404:byte
extern unk_b61408:byte
extern unk_b6140c:byte
extern unk_b61410:byte
extern unk_b61c3c:byte
public sub_4e52a0
public loc_4e52e8
public loc_4e52fa
public loc_4e534d
public loc_4e5358
public loc_4e53a7
public loc_4e53ad
.text segment byte public use32 'CODE'
sub_4e52a0:
mov al, byte ptr ds:[_ZN23CAEPedSpeechAudioEntity27s_bPedConversationHappeningE]
push ebx
xor ebx, ebx
db 03Ah,0C3h ; cmp al, bl
je near ptr loc_4e53ad
mov dx, word ptr ds:[unk_b61408]
cmp dx, bx
jl near ptr loc_4e53a7
cmp word ptr ds:[unk_b61404], bx
jl near ptr loc_4e53a7
movsx eax, dx
imul eax, eax, 01Ch
movsx ecx, word ptr [eax + _ZN23CAEPedSpeechAudioEntity16s_PedSpeechSlotsE]
cmp ecx, ebx
jle short loc_4e52fa
cmp ecx, 3
jle short loc_4e52e8
cmp ecx, 5
jne short loc_4e52fa
loc_4e52e8:
mov ecx, dword ptr [eax + unk_b61c3c]
call near ptr sub_4e3fb0
mov dx, word ptr ds:[unk_b61408]
loc_4e52fa:
movsx eax, dx
imul eax, eax, 01Ch
add eax, offset _ZN23CAEPedSpeechAudioEntity16s_PedSpeechSlotsE
push esi
or esi, 0FFFFFFFFh
mov word ptr [eax], bx
mov dword ptr [eax + 4], ebx
mov dword ptr [eax + 8], ebx
mov word ptr [eax + 0Ch], si
mov word ptr [eax + 0Eh], si
mov dword ptr [eax + 010h], ebx
mov word ptr [eax + 014h], si
mov word ptr [eax + 016h], si
mov byte ptr [eax + 019h], bl
mov byte ptr [eax + 01Ah], bl
mov byte ptr [eax + 018h], bl
movsx eax, word ptr ds:[unk_b61404]
imul eax, eax, 01Ch
movsx ecx, word ptr [eax + _ZN23CAEPedSpeechAudioEntity16s_PedSpeechSlotsE]
cmp ecx, ebx
jle short loc_4e5358
cmp ecx, 3
jle short loc_4e534d
cmp ecx, 5
jne short loc_4e5358
loc_4e534d:
mov ecx, dword ptr [eax + unk_b61c3c]
call near ptr sub_4e3fb0
loc_4e5358:
movsx eax, word ptr ds:[unk_b61404]
imul eax, eax, 01Ch
add eax, offset _ZN23CAEPedSpeechAudioEntity16s_PedSpeechSlotsE
mov word ptr [eax + 0Ch], si
mov word ptr [eax + 0Eh], si
mov word ptr [eax + 014h], si
mov word ptr [eax + 016h], si
mov word ptr ds:[unk_b61408], si
mov word ptr ds:[unk_b61404], si
mov word ptr [eax], bx
mov dword ptr [eax + 4], ebx
mov dword ptr [eax + 8], ebx
mov dword ptr [eax + 010h], ebx
mov byte ptr [eax + 019h], bl
mov byte ptr [eax + 01Ah], bl
mov byte ptr [eax + 018h], bl
mov dword ptr ds:[unk_b61410], ebx
mov dword ptr ds:[unk_b6140c], ebx
pop esi
loc_4e53a7:
mov byte ptr ds:[_ZN23CAEPedSpeechAudioEntity27s_bPedConversationHappeningE], bl
loc_4e53ad:
pop ebx
ret
db 090h
.text ends
end
