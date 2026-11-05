.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN7CReplay10pStoredCamE:byte
extern _ZN7CReplay14bReplayEnabledE:byte
extern _ZN7CReplay19MarkEverythingAsNewEv:near
extern _ZN7CReplay20bPlayingBackFromFileE:byte
extern _ZN7CReplay4ModeE:byte
extern _ZN7CReplay6RecordE:byte
extern _ZN7CReplay7BuffersE:byte
extern unk_97facc:byte
extern unk_97fad0:byte
extern unk_97faf4:byte
extern unk_97fb00:byte
extern unk_97fb04:byte
extern unk_97fb08:byte
extern unk_97fb0c:byte
extern unk_97fb64:byte
extern unk_97fb68:byte
extern unk_97fb6c:byte
extern unk_97fb74:byte
extern unk_97fb78:byte
extern unk_97fb7c:byte
extern unk_97fb80:byte
public _ZN7CReplay4InitEv
.text segment byte public use32 'CODE'
_ZN7CReplay4InitEv:
xor eax, eax
xor ecx, ecx
mov dword ptr ds:[unk_97fb7c], ecx
mov dword ptr ds:[_ZN7CReplay6RecordE], eax
mov dword ptr ds:[unk_97fb64], eax
mov dword ptr ds:[unk_97fb68], eax
mov byte ptr ds:[unk_97fb6c], al
mov byte ptr ds:[_ZN7CReplay4ModeE], al
mov dword ptr ds:[unk_97fb0c], eax
mov dword ptr ds:[unk_97fb08], eax
mov dword ptr ds:[unk_97fb04], eax
mov dword ptr ds:[unk_97fb00], eax
mov dword ptr ds:[_ZN7CReplay10pStoredCamE], eax
mov dword ptr ds:[unk_97faf4], eax
mov dword ptr ds:[unk_97fb80], ecx
mov byte ptr ds:[unk_97fb78], al
mov dword ptr ds:[unk_97fb74], offset _ZN7CReplay7BuffersE
mov byte ptr ds:[unk_97fb7c], 2
mov byte ptr ds:[_ZN7CReplay7BuffersE], al
mov byte ptr ds:[_ZN7CReplay20bPlayingBackFromFileE], al
mov byte ptr ds:[unk_97facc], al
mov dword ptr ds:[unk_97fad0], eax
mov byte ptr ds:[_ZN7CReplay14bReplayEnabledE], 1
jmp near ptr _ZN7CReplay19MarkEverythingAsNewEv
db 090h,090h,090h
.text ends
end
