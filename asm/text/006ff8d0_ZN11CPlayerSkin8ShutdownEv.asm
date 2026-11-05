.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN11CPlayerSkin9m_txdSlotE:byte
extern _ZN9CTxdStore13RemoveTxdSlotEi:near
public _ZN11CPlayerSkin8ShutdownEv
.text segment byte public use32 'CODE'
_ZN11CPlayerSkin8ShutdownEv:
mov eax, dword ptr ds:[_ZN11CPlayerSkin9m_txdSlotE]
push eax
call near ptr _ZN9CTxdStore13RemoveTxdSlotEi
pop ecx
ret
db 090h,090h,090h
.text ends
end
