.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN11CPlayerInfoaSERKS_:near
extern _ZN6CWorld7PlayersE:byte
extern _ZN7CReplay10PlayerInfoE:byte
extern unk_a430b4:byte
extern unk_a430b8:byte
extern unk_a430bc:byte
extern unk_a43234:byte
public _ZN7CReplay26RestorePlayerInfoVariablesEv
.text segment byte public use32 'CODE'
_ZN7CReplay26RestorePlayerInfoVariablesEv:
push offset _ZN7CReplay10PlayerInfoE
mov ecx, offset _ZN6CWorld7PlayersE
call near ptr _ZN11CPlayerInfoaSERKS_
xor eax, eax
mov dword ptr ds:[unk_a430b4], eax
mov dword ptr ds:[unk_a430b8], eax
mov dword ptr ds:[unk_a430bc], eax
mov dword ptr ds:[unk_a43234], eax
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
