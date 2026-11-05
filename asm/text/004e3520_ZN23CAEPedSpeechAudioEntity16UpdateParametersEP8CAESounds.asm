.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN18CTaskComplexFacial7StopAllEv:near
extern _ZN23CAEPedSpeechAudioEntity16s_PedSpeechSlotsE:byte
extern _ZN23CAEPedSpeechAudioEntity27s_bPedConversationHappeningE:byte
extern _ZN23CAEPedSpeechAudioEntity30s_bPlayerConversationHappeningE:byte
extern _ZN7CMatrixD2Ev:near
extern _ZN8CAESound11SetPositionE7CVector:near
extern _ZN8CAESound9StopSoundEv:near
extern _ZNK12CTaskManager16GetTaskSecondaryEi:near
extern _eh_handler_4e3520:near
extern unk_b613e5:byte
extern unk_b61400:byte
extern unk_b61404:byte
extern unk_b61408:byte
extern unk_b6140c:byte
extern unk_b61410:byte
public _ZN23CAEPedSpeechAudioEntity16UpdateParametersEP8CAESounds
public loc_4e356e
public loc_4e35dc
public loc_4e35fc
public loc_4e3620
public loc_4e3622
public loc_4e3632
public loc_4e367e
public loc_4e36b3
public loc_4e36cb
public loc_4e36ce
public loc_4e36ec
.text segment byte public use32 'CODE'
_ZN23CAEPedSpeechAudioEntity16UpdateParametersEP8CAESounds:
push -1
push offset _eh_handler_4e3520
mov eax, dword ptr fs:[0]
push eax
mov dword ptr fs:[0], esp
sub esp, 048h
push esi
mov esi, ecx
xor ecx, ecx
push edi
mov dword ptr [esp + 048h], ecx
mov dword ptr [esp + 04Ch], ecx
or edi, 0FFFFFFFFh
cmp word ptr [esp + 064h], di
mov dword ptr [esp + 058h], ecx
jne near ptr loc_4e367e
cmp word ptr [esi + 092h], 2
mov byte ptr [esi + 098h], cl
jne short loc_4e356e
mov byte ptr ds:[unk_b613e5], cl
loc_4e356e:
movsx eax, word ptr [esi + 0A8h]
imul eax, eax, 01Ch
add eax, offset _ZN23CAEPedSpeechAudioEntity16s_PedSpeechSlotsE
mov word ptr [eax], cx
mov dword ptr [eax + 4], ecx
mov dword ptr [eax + 8], ecx
mov word ptr [eax + 0Ch], di
mov word ptr [eax + 0Eh], di
mov dword ptr [eax + 010h], ecx
mov word ptr [eax + 014h], di
mov word ptr [eax + 016h], di
mov byte ptr [eax + 019h], cl
mov byte ptr [eax + 01Ah], cl
mov byte ptr [eax + 018h], cl
mov dword ptr [esi + 0A0h], ecx
mov word ptr [esi + 0A4h], di
mov word ptr [esi + 0A6h], di
cmp byte ptr ds:[_ZN23CAEPedSpeechAudioEntity27s_bPedConversationHappeningE], cl
je short loc_4e35fc
mov eax, dword ptr ds:[unk_b61410]
add eax, 0294h
cmp esi, eax
jne short loc_4e35dc
mov ax, word ptr [esi + 0A8h]
cmp ax, word ptr ds:[unk_b61408]
je short loc_4e3622
loc_4e35dc:
mov edx, dword ptr ds:[unk_b6140c]
add edx, 0294h
cmp esi, edx
jne short loc_4e3632
mov ax, word ptr [esi + 0A8h]
cmp ax, word ptr ds:[unk_b61404]
jmp short loc_4e3620
loc_4e35fc:
cmp byte ptr ds:[_ZN23CAEPedSpeechAudioEntity30s_bPlayerConversationHappeningE], cl
je short loc_4e3632
mov eax, dword ptr ds:[unk_b61400]
add eax, 0294h
cmp esi, eax
jne short loc_4e3632
mov ax, word ptr [esi + 0A8h]
cmp word ptr ds:[unk_b61408], ax
loc_4e3620:
jne short loc_4e3632
loc_4e3622:
movsx eax, ax
imul eax, eax, 01Ch
add eax, offset _ZN23CAEPedSpeechAudioEntity16s_PedSpeechSlotsE
mov word ptr [eax], 4
loc_4e3632:
mov edx, dword ptr [esi + 4]
mov word ptr [esi + 0A8h], di
mov byte ptr [esi + 09Ch], cl
mov eax, dword ptr [edx + 047Ch]
cmp eax, ecx
je near ptr loc_4e36ec
push 3
lea ecx, [eax + 4]
call near ptr _ZNK12CTaskManager16GetTaskSecondaryEi
test eax, eax
je near ptr loc_4e36ec
mov eax, dword ptr [esi + 4]
mov eax, dword ptr [eax + 047Ch]
push 3
lea ecx, [eax + 4]
call near ptr _ZNK12CTaskManager16GetTaskSecondaryEi
mov ecx, eax
call near ptr _ZN18CTaskComplexFacial7StopAllEv
jmp short loc_4e36ec
loc_4e367e:
movsx eax, word ptr [esi + 0A8h]
imul eax, eax, 01Ch
add eax, offset _ZN23CAEPedSpeechAudioEntity16s_PedSpeechSlotsE
mov word ptr [eax], 5
mov eax, dword ptr [esi + 4]
mov edx, dword ptr [eax + 046Ch]
test dh, dh
jns short loc_4e36b3
cmp byte ptr [eax + 0754h], 2
jne short loc_4e36b3
mov ecx, dword ptr [esp + 060h]
call near ptr _ZN8CAESound9StopSoundEv
jmp short loc_4e36ec
loc_4e36b3:
cmp byte ptr [esi + 09Bh], cl
jne short loc_4e36ec
cmp eax, ecx
je short loc_4e36ec
mov edx, dword ptr [eax + 014h]
cmp edx, ecx
je short loc_4e36cb
lea eax, [edx + 030h]
jmp short loc_4e36ce
loc_4e36cb:
add eax, 4
loc_4e36ce:
mov edx, dword ptr [eax]
sub esp, 0Ch
mov ecx, esp
mov dword ptr [ecx], edx
mov edx, dword ptr [eax + 4]
mov eax, dword ptr [eax + 8]
mov dword ptr [ecx + 4], edx
mov dword ptr [ecx + 8], eax
mov ecx, dword ptr [esp + 06Ch]
call near ptr _ZN8CAESound11SetPositionE7CVector
loc_4e36ec:
lea ecx, [esp + 8]
mov dword ptr [esp + 058h], edi
call near ptr _ZN7CMatrixD2Ev
mov ecx, dword ptr [esp + 050h]
pop edi
mov dword ptr fs:[0], ecx
pop esi
add esp, 054h
ret 8
db 090h,090h,090h,090h
.text ends
end
