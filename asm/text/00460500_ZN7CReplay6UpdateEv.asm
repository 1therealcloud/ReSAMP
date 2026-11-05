.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern ControlsManager:byte
extern _Z16PlayReplayFromHDv:near
extern _ZN12CCutsceneMgr21ms_cutsceneProcessingE:byte
extern _ZN17CEntryExitManager17ms_exitEnterStateE:byte
extern _ZN24CControllerConfigManager24GetIsKeyboardKeyJustDownE10RsKeyCodes:near
extern _ZN4CPad6GetPadEi:near
extern _ZN6CTimer11m_CodePauseE:byte
extern _ZN6CTimer11m_UserPauseE:byte
extern _ZN6CTimer22m_snTimeInMillisecondsE:byte
extern _ZN7CReplay14FinishPlaybackEv:near
extern _ZN7CReplay14SaveReplayToHDEv:near
extern _ZN7CReplay14bReplayEnabledE:byte
extern _ZN7CReplay15RecordThisFrameEv:near
extern _ZN7CReplay15TriggerPlaybackEhfffb:near
extern _ZN7CReplay17PlayBackThisFrameEv:near
extern _ZN7CReplay4InitEv:near
extern _ZN7CReplay4ModeE:byte
extern unk_97fb40:byte
extern unk_ba67a4:byte
extern unk_c3efab:byte
public _ZN7CReplay6UpdateEv
public loc_460567
public loc_460585
public loc_4605c5
public loc_4605c6
public loc_4605de
public loc_4605f6
public loc_460620
public loc_460625
.text segment byte public use32 'CODE'
_ZN7CReplay6UpdateEv:
mov al, byte ptr ds:[_ZN12CCutsceneMgr21ms_cutsceneProcessingE]
test al, al
jne near ptr loc_460625
push 0
call near ptr _ZN4CPad6GetPadEi
add esp, 4
cmp word ptr [eax + 010Eh], 0
jne near ptr loc_460625
mov al, byte ptr ds:[unk_ba67a4]
test al, al
jne near ptr loc_460625
mov eax, dword ptr ds:[_ZN17CEntryExitManager17ms_exitEnterStateE]
test eax, eax
jne near ptr loc_460625
mov al, byte ptr ds:[_ZN6CTimer11m_CodePauseE]
test al, al
jne short loc_4605c5
mov al, byte ptr ds:[_ZN6CTimer11m_UserPauseE]
test al, al
jne short loc_4605c5
movzx eax, byte ptr ds:[_ZN7CReplay4ModeE]
sub eax, 0
je short loc_460567
dec eax
jne short loc_460585
call near ptr _ZN7CReplay17PlayBackThisFrameEv
jmp short loc_460585
loc_460567:
mov eax, dword ptr ds:[_ZN6CTimer22m_snTimeInMillisecondsE]
mov edx, dword ptr ds:[unk_97fb40]
mov ecx, eax
sub ecx, edx
cmp ecx, 01Ah
jbe short loc_460585
mov dword ptr ds:[unk_97fb40], eax
call near ptr _ZN7CReplay15RecordThisFrameEv
loc_460585:
mov al, byte ptr ds:[unk_c3efab]
test al, al
jne short loc_4605c5
mov al, byte ptr ds:[_ZN7CReplay14bReplayEnabledE]
test al, al
je short loc_4605c5
mov al, byte ptr ds:[_ZN7CReplay4ModeE]
test al, al
jne short loc_4605f6
push 03E9h
mov ecx, offset ControlsManager
call near ptr _ZN24CControllerConfigManager24GetIsKeyboardKeyJustDownE10RsKeyCodes
test al, al
je short loc_4605c6
push 0
push 0
push 0
push 0
push 0
call near ptr _ZN7CReplay15TriggerPlaybackEhfffb
add esp, 014h
loc_4605c5:
ret
loc_4605c6:
push 03EAh
mov ecx, offset ControlsManager
call near ptr _ZN24CControllerConfigManager24GetIsKeyboardKeyJustDownE10RsKeyCodes
test al, al
je short loc_4605de
jmp near ptr _ZN7CReplay14SaveReplayToHDEv
loc_4605de:
push 03EBh
mov ecx, offset ControlsManager
call near ptr _ZN24CControllerConfigManager24GetIsKeyboardKeyJustDownE10RsKeyCodes
test al, al
je short loc_4605c5
jmp near ptr _Z16PlayReplayFromHDv
loc_4605f6:
cmp al, 1
jne short loc_4605c5
push 03E9h
mov ecx, offset ControlsManager
call near ptr _ZN24CControllerConfigManager24GetIsKeyboardKeyJustDownE10RsKeyCodes
test al, al
jne short loc_460620
push 03EBh
mov ecx, offset ControlsManager
call near ptr _ZN24CControllerConfigManager24GetIsKeyboardKeyJustDownE10RsKeyCodes
test al, al
je short loc_4605c5
loc_460620:
jmp near ptr _ZN7CReplay14FinishPlaybackEv
loc_460625:
jmp near ptr _ZN7CReplay4InitEv
db 090h,090h,090h,090h,090h,090h
.text ends
end
