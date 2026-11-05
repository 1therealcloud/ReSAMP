.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _Z13FindPlayerPedi:near
extern _ZN23CAEPedSpeechAudioEntity20s_bAllSpeechDisabledE:byte
extern _ZN23CAEPedSpeechAudioEntity27s_bPedConversationHappeningE:byte
extern _ZN23CAEPedSpeechAudioEntity30s_bPlayerConversationHappeningE:byte
extern dummy_5EFF50:near
extern sub_4e3870:near
extern unk_b61400:byte
public sub_4e38c0
public loc_4e38cc
public loc_4e38db
public loc_4e38df
.text segment byte public use32 'CODE'
sub_4e38c0:
mov al, byte ptr ds:[_ZN23CAEPedSpeechAudioEntity20s_bAllSpeechDisabledE]
test al, al
je short loc_4e38cc
xor al, al
ret
loc_4e38cc:
push esi
mov esi, dword ptr [esp + 8]
mov al, byte ptr [esi + 032Eh]
test al, al
je short loc_4e38df
loc_4e38db:
xor al, al
pop esi
ret
loc_4e38df:
mov al, byte ptr [esi + 032Dh]
test al, al
jne short loc_4e38db
push -1
call near ptr _Z13FindPlayerPedi
add esp, 4
test eax, eax
je short loc_4e38db
push -1
call near ptr _Z13FindPlayerPedi
mov cl, byte ptr [eax + 032Dh]
add eax, 0294h
add esp, 4
test cl, cl
jne short loc_4e38db
push -1
call near ptr _Z13FindPlayerPedi
mov cl, byte ptr [eax + 032Eh]
add eax, 0294h
add esp, 4
test cl, cl
jne short loc_4e38db
mov al, byte ptr ds:[_ZN23CAEPedSpeechAudioEntity27s_bPedConversationHappeningE]
test al, al
jne short loc_4e38db
mov al, byte ptr ds:[_ZN23CAEPedSpeechAudioEntity30s_bPlayerConversationHappeningE]
test al, al
jne short loc_4e38db
mov ecx, esi
call near ptr dummy_5EFF50
test al, al
jne short loc_4e38db
call near ptr sub_4e3870
test al, al
je short loc_4e38db
mov al, 1
mov dword ptr ds:[unk_b61400], esi
mov byte ptr ds:[_ZN23CAEPedSpeechAudioEntity30s_bPlayerConversationHappeningE], al
pop esi
ret
db 090h,090h
.text ends
end
