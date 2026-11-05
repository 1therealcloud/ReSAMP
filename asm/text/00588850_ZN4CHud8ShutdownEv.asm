.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN4CHud7SpritesE:byte
extern _ZN9CSprite2d6DeleteEv:near
extern _ZN9CTxdStore11FindTxdSlotEPKc:near
extern _ZN9CTxdStore13RemoveTxdSlotEi:near
extern aHud:byte
extern unk_bab214:byte
public _ZN4CHud8ShutdownEv
public loc_588856
.text segment byte public use32 'CODE'
_ZN4CHud8ShutdownEv:
push esi
mov esi, offset _ZN4CHud7SpritesE
loc_588856:
mov ecx, esi
call near ptr _ZN9CSprite2d6DeleteEv
add esi, 4
cmp esi, offset unk_bab214
jl short loc_588856
push offset aHud
call near ptr _ZN9CTxdStore11FindTxdSlotEPKc
push eax
call near ptr _ZN9CTxdStore13RemoveTxdSlotEi
add esp, 8
pop esi
ret
db 090h,090h,090h
.text ends
end
