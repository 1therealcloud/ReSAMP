.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_969175:byte
public _ZN6CCheat9RiotCheatEv
.text segment byte public use32 'CODE'
_ZN6CCheat9RiotCheatEv:
mov al, byte ptr ds:[unk_969175]
test al, al
sete al
mov byte ptr ds:[unk_969175], al
ret
.text ends
end
