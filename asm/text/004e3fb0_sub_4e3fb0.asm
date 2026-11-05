.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN18CTaskComplexFacial7StopAllEv:near
extern _ZN23CAEPedSpeechAudioEntity16s_PedSpeechSlotsE:byte
extern _ZN8CAESound18StopSoundAndForgetEv:near
extern _ZNK12CTaskManager16GetTaskSecondaryEi:near
extern sub_4e3350:near
extern unk_b613e5:byte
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
public sub_4e3fb0
public loc_4e4005
public loc_4e4028
public loc_4e402e
public loc_4e40b3
public loc_4e40ec
public loc_4e40f1
public loc_4e4107
public loc_4e410f
.text segment byte public use32 'CODE'
sub_4e3fb0:
push ebx
push esi
mov esi, ecx
mov al, byte ptr [esi + 090h]
xor ebx, ebx
db 03Ah,0C3h ; cmp al, bl
je near ptr loc_4e410f
cmp byte ptr [esi + 098h], bl
je near ptr loc_4e410f
mov eax, dword ptr [esi + 4]
mov eax, dword ptr [eax + 047Ch]
cmp eax, ebx
je short loc_4e4005
push 3
lea ecx, [eax + 4]
call near ptr _ZNK12CTaskManager16GetTaskSecondaryEi
test eax, eax
je short loc_4e4005
mov ecx, dword ptr [esi + 4]
mov eax, dword ptr [ecx + 047Ch]
push 3
lea ecx, [eax + 4]
call near ptr _ZNK12CTaskManager16GetTaskSecondaryEi
mov ecx, eax
call near ptr _ZN18CTaskComplexFacial7StopAllEv
loc_4e4005:
movsx edx, word ptr [esi + 0A8h]
imul edx, edx, 01Ch
cmp word ptr [edx + _ZN23CAEPedSpeechAudioEntity16s_PedSpeechSlotsE], 5
jne short loc_4e402e
mov ecx, dword ptr [esi + 0A0h]
cmp ecx, ebx
je short loc_4e4028
call near ptr _ZN8CAESound18StopSoundAndForgetEv
loc_4e4028:
mov dword ptr [esi + 0A0h], ebx
loc_4e402e:
movsx eax, word ptr [esi + 0A8h]
imul eax, eax, 01Ch
mov cl, byte ptr [eax + unk_b61c51]
push edi
or edi, 0FFFFFFFFh
db 03Ah,0CBh ; cmp cl, bl
je short loc_4e40b3
mov word ptr [eax + _ZN23CAEPedSpeechAudioEntity16s_PedSpeechSlotsE], bx
mov dword ptr [eax + unk_b61c3c], ebx
mov dword ptr [eax + unk_b61c40], ebx
mov word ptr [eax + unk_b61c44], di
mov word ptr [eax + unk_b61c46], di
mov dword ptr [eax + unk_b61c48], ebx
mov word ptr [eax + unk_b61c4c], di
mov word ptr [eax + unk_b61c4e], di
mov byte ptr [eax + unk_b61c51], bl
mov byte ptr [eax + unk_b61c52], bl
mov byte ptr [eax + unk_b61c50], bl
movsx eax, word ptr [esi + 0A8h]
imul eax, eax, 01Ch
mov byte ptr [eax + unk_b61c51], 1
movsx ecx, word ptr [esi + 0A8h]
imul ecx, ecx, 01Ch
mov word ptr [ecx + _ZN23CAEPedSpeechAudioEntity16s_PedSpeechSlotsE], 4
jmp short loc_4e40f1
loc_4e40b3:
cmp byte ptr [eax + unk_b61c52], bl
lea ecx, [eax + _ZN23CAEPedSpeechAudioEntity16s_PedSpeechSlotsE]
je short loc_4e40ec
call near ptr sub_4e3350
movsx edx, word ptr [esi + 0A8h]
imul edx, edx, 01Ch
mov byte ptr [edx + unk_b61c52], 1
movsx eax, word ptr [esi + 0A8h]
imul eax, eax, 01Ch
mov word ptr [eax + _ZN23CAEPedSpeechAudioEntity16s_PedSpeechSlotsE], 4
jmp short loc_4e40f1
loc_4e40ec:
call near ptr sub_4e3350
loc_4e40f1:
cmp word ptr [esi + 092h], 2
mov byte ptr [esi + 098h], bl
jne short loc_4e4107
mov byte ptr ds:[unk_b613e5], bl
loc_4e4107:
mov word ptr [esi + 0A8h], di
pop edi
loc_4e410f:
pop esi
pop ebx
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
