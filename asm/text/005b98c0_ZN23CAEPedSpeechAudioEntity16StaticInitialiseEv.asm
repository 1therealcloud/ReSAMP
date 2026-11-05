.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN15CAEAudioUtility22GetRandomNumberInRangeEii:near
extern _ZN23CAEPedSpeechAudioEntity20s_bAllSpeechDisabledE:byte
extern _ZN23CAEPedSpeechAudioEntity21s_nCJMoodOverrideTimeE:byte
extern _ZN23CAEPedSpeechAudioEntity27s_bPedConversationHappeningE:byte
extern _ZN23CAEPedSpeechAudioEntity30s_bPlayerConversationHappeningE:byte
extern _ZN23CAEPedSpeechAudioEntity5ResetEv:near
extern _ZN6CTimer22m_snTimeInMillisecondsE:byte
extern gGlobalSpeechContextNextPlayTime:byte
extern unk_b613e4:byte
extern unk_b613e5:byte
extern unk_b613ee:byte
extern unk_b61400:byte
extern unk_b61404:byte
extern unk_b61408:byte
extern unk_b6140c:byte
extern unk_b61410:byte
extern unk_b61414:byte
extern unk_b6141a:byte
extern unk_b61c40:byte
extern wForceFatDialogue:byte
extern wForceGangsterDialogue:byte
extern wForceMood:byte
extern wForceWellDressedDialogue:byte
public _ZN23CAEPedSpeechAudioEntity16StaticInitialiseEv
public loc_5b98d2
public loc_5b9910
public loc_5b9940
public loc_5b99a2
.text segment byte public use32 'CODE'
_ZN23CAEPedSpeechAudioEntity16StaticInitialiseEv:
push ecx
push ebx
push esi
xor ebx, ebx
mov eax, offset unk_b61c40
mov ecx, 6
or esi, 0FFFFFFFFh
loc_5b98d2:
mov word ptr [eax - 8], bx
mov dword ptr [eax - 4], ebx
mov dword ptr [eax], ebx
mov word ptr [eax + 4], si
mov word ptr [eax + 6], si
mov dword ptr [eax + 8], ebx
mov word ptr [eax + 0Ch], si
mov word ptr [eax + 0Eh], si
mov byte ptr [eax + 011h], bl
mov byte ptr [eax + 012h], bl
mov byte ptr [eax + 010h], bl
add eax, 01Ch
dec ecx
jne short loc_5b98d2
mov eax, offset unk_b6141a
mov ecx, 096h
jmp short loc_5b9910
db 08Dh,0A4h,024h,00h,00h,00h,00h ; lea esp, [esp]
loc_5b9910:
mov word ptr [eax - 2], si
mov word ptr [eax], si
add eax, 4
dec ecx
jne short loc_5b9910
push ebp
push edi
mov word ptr ds:[unk_b61414], bx
call near ptr _ZN23CAEPedSpeechAudioEntity5ResetEv
mov edi, offset gGlobalSpeechContextNextPlayTime
mov dword ptr [esp + 010h], 0168h
jmp short loc_5b9940
db 08Dh,09Bh,00h,00h,00h,00h ; lea ebx, [ebx]
loc_5b9940:
mov ebp, dword ptr ds:[_ZN6CTimer22m_snTimeInMillisecondsE]
push 01B58h
push 0BB8h
call near ptr _ZN15CAEAudioUtility22GetRandomNumberInRangeEii
add eax, ebp
mov dword ptr [edi], eax
mov eax, dword ptr [esp + 018h]
add esp, 8
add edi, 4
dec eax
mov dword ptr [esp + 010h], eax
jne short loc_5b9940
pop edi
mov dword ptr ds:[unk_b61410], ebx
mov dword ptr ds:[unk_b6140c], ebx
mov word ptr ds:[unk_b61408], si
mov word ptr ds:[unk_b61404], si
mov dword ptr ds:[unk_b61400], ebx
mov byte ptr ds:[_ZN23CAEPedSpeechAudioEntity27s_bPedConversationHappeningE], bl
mov byte ptr ds:[_ZN23CAEPedSpeechAudioEntity30s_bPlayerConversationHappeningE], bl
mov eax, offset unk_b613ee
mov ecx, 4
pop ebp
loc_5b99a2:
mov word ptr [eax - 2], si
mov word ptr [eax], si
add eax, 4
dec ecx
jne short loc_5b99a2
mov word ptr ds:[wForceMood], si
mov word ptr ds:[wForceGangsterDialogue], si
mov word ptr ds:[wForceFatDialogue], si
mov word ptr ds:[wForceWellDressedDialogue], si
pop esi
mov word ptr ds:[unk_b61414], bx
mov byte ptr ds:[_ZN23CAEPedSpeechAudioEntity20s_bAllSpeechDisabledE], bl
mov byte ptr ds:[unk_b613e5], bl
mov byte ptr ds:[unk_b613e4], bl
mov dword ptr ds:[_ZN23CAEPedSpeechAudioEntity21s_nCJMoodOverrideTimeE], ebx
pop ebx
pop ecx
ret
db 090h,090h
.text ends
end
