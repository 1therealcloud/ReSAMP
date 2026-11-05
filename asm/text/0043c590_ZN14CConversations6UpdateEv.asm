.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern AudioEngine:byte
extern CAudio__isWavEnded:near
extern CAudio__isWavLoaded:near
extern CAudio__playWav:near
extern _ZN14CConversations18m_AwkwardSayStatusE:byte
extern _ZN19CConversationForPed6UpdateEv:near
extern unk_9691d8:byte
extern unk_969360:byte
public _ZN14CConversations6UpdateEv
public loc_43c5ba
public loc_43c5c0
public loc_43c5d4
public loc_43c5fa
.text segment byte public use32 'CODE'
_ZN14CConversations6UpdateEv:
mov eax, dword ptr ds:[_ZN14CConversations18m_AwkwardSayStatusE]
dec eax
je short loc_43c5d4
dec eax
jne short loc_43c5ba
db 068h,00h,00h,00h,00h ; push 0
mov ecx, offset AudioEngine
call near ptr CAudio__isWavEnded
test al, al
je short loc_43c5fa
mov esi, esi
mov dword ptr ds:[_ZN14CConversations18m_AwkwardSayStatusE], 0
loc_43c5ba:
push esi
mov esi, offset unk_9691d8
loc_43c5c0:
mov ecx, esi
call near ptr _ZN19CConversationForPed6UpdateEv
add esi, 01Ch
cmp esi, offset unk_969360
jl short loc_43c5c0
pop esi
ret
loc_43c5d4:
push 0
mov ecx, offset AudioEngine
call near ptr CAudio__isWavLoaded
cmp al, 1
jne short loc_43c5fa
push 0
mov ecx, offset AudioEngine
call near ptr CAudio__playWav
mov dword ptr ds:[_ZN14CConversations18m_AwkwardSayStatusE], 2
loc_43c5fa:
ret
db 090h,090h,090h,090h,090h
.text ends
end
