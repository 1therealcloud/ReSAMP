.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN11CPlayerInfoaSERKS_:near
extern _ZN6CWorld7PlayersE:byte
extern _ZN7CReplay10PlayerInfoE:byte
extern unk_b7cd9c:byte
extern unk_b7cda0:byte
extern unk_b7cda4:byte
extern unk_b7cde4:byte
extern unk_b7cde8:byte
extern unk_b7cf1c:byte
public _ZN7CReplay24StorePlayerInfoVariablesEv
.text segment byte public use32 'CODE'
_ZN7CReplay24StorePlayerInfoVariablesEv:
push offset _ZN6CWorld7PlayersE
mov ecx, offset _ZN7CReplay10PlayerInfoE
call near ptr _ZN11CPlayerInfoaSERKS_
xor eax, eax
mov dword ptr ds:[unk_b7cd9c], eax
mov dword ptr ds:[unk_b7cda0], eax
mov dword ptr ds:[unk_b7cda4], eax
mov dword ptr ds:[unk_b7cf1c], eax
mov dword ptr ds:[unk_b7cde4], eax
mov dword ptr ds:[unk_b7cde8], eax
ret
.text ends
end
