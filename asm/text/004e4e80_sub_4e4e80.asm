.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN23CAEPedSpeechAudioEntity16s_PedSpeechSlotsE:byte
extern _ZN8CAESound18StopSoundAndForgetEv:near
public sub_4e4e80
public loc_4e4ebb
public loc_4e4ec1
public loc_4e4f05
.text segment byte public use32 'CODE'
sub_4e4e80:
push ebx
push esi
mov esi, ecx
mov al, byte ptr [esi + 090h]
xor ebx, ebx
db 03Ah,0C3h ; cmp al, bl
je short loc_4e4f05
cmp byte ptr [esi + 098h], bl
je short loc_4e4f05
movsx eax, word ptr [esi + 0A8h]
imul eax, eax, 01Ch
cmp word ptr [eax + _ZN23CAEPedSpeechAudioEntity16s_PedSpeechSlotsE], 5
jne short loc_4e4ec1
mov ecx, dword ptr [esi + 0A0h]
cmp ecx, ebx
je short loc_4e4ebb
call near ptr _ZN8CAESound18StopSoundAndForgetEv
loc_4e4ebb:
mov dword ptr [esi + 0A0h], ebx
loc_4e4ec1:
movsx eax, word ptr [esi + 0A8h]
imul eax, eax, 01Ch
add eax, offset _ZN23CAEPedSpeechAudioEntity16s_PedSpeechSlotsE
or ecx, 0FFFFFFFFh
mov word ptr [eax], bx
mov dword ptr [eax + 4], ebx
mov dword ptr [eax + 8], ebx
mov word ptr [eax + 0Ch], cx
mov word ptr [eax + 0Eh], cx
mov dword ptr [eax + 010h], ebx
mov word ptr [eax + 014h], cx
mov word ptr [eax + 016h], cx
mov byte ptr [eax + 019h], bl
mov byte ptr [eax + 01Ah], bl
mov byte ptr [eax + 018h], bl
mov byte ptr [esi + 098h], bl
mov word ptr [esi + 0A8h], cx
loc_4e4f05:
pop esi
pop ebx
ret
db 090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
