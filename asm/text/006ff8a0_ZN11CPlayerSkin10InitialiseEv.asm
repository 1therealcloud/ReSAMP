.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN11CPlayerSkin9m_txdSlotE:byte
extern _ZN9CTxdStore10AddTxdSlotEPKcS1_b:near
extern _ZN9CTxdStore6AddRefEi:near
extern _ZN9CTxdStore6CreateEi:near
extern aSkin:byte
public _ZN11CPlayerSkin10InitialiseEv
.text segment byte public use32 'CODE'
_ZN11CPlayerSkin10InitialiseEv:
push offset aSkin
call near ptr _ZN9CTxdStore10AddTxdSlotEPKcS1_b
push eax
mov dword ptr ds:[_ZN11CPlayerSkin9m_txdSlotE], eax
call near ptr _ZN9CTxdStore6CreateEi
mov eax, dword ptr ds:[_ZN11CPlayerSkin9m_txdSlotE]
push eax
call near ptr _ZN9CTxdStore6AddRefEi
add esp, 0Ch
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
