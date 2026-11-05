.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN7CReplay19MarkEverythingAsNewEv:near
extern _ZN7CReplay4ModeE:byte
extern _ZN7CReplay6RecordE:byte
extern _ZN7CReplay7BuffersE:byte
extern unk_97fb74:byte
extern unk_97fb78:byte
extern unk_97fb7c:byte
extern unk_97fb80:byte
public _ZN7CReplay17EmptyReplayBufferEv
public loc_45ecce
.text segment byte public use32 'CODE'
_ZN7CReplay17EmptyReplayBufferEv:
cmp byte ptr ds:[_ZN7CReplay4ModeE], 1
je short loc_45ecce
xor eax, eax
xor ecx, ecx
mov dword ptr ds:[unk_97fb7c], ecx
mov dword ptr ds:[_ZN7CReplay6RecordE], eax
mov dword ptr ds:[unk_97fb80], ecx
mov byte ptr ds:[unk_97fb78], al
mov dword ptr ds:[unk_97fb74], offset _ZN7CReplay7BuffersE
mov byte ptr ds:[unk_97fb7c], 2
mov byte ptr ds:[_ZN7CReplay7BuffersE], al
jmp near ptr _ZN7CReplay19MarkEverythingAsNewEv
loc_45ecce:
ret
db 090h
.text ends
end
