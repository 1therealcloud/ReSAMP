.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN5CFont6SpriteE:byte
extern _ZN9CSprite2d6DeleteEv:near
extern _ZN9CTxdStore11FindTxdSlotEPKc:near
extern _ZN9CTxdStore13RemoveTxdSlotEi:near
extern aFonts:byte
extern aPs2btns:byte
extern unk_c71ad4:byte
extern unk_c71adc:byte
public _ZN5CFont8ShutdownEv
public loc_7189e3
.text segment byte public use32 'CODE'
_ZN5CFont8ShutdownEv:
push esi
push edi
mov ecx, offset _ZN5CFont6SpriteE
call near ptr _ZN9CSprite2d6DeleteEv
mov ecx, offset unk_c71ad4
call near ptr _ZN9CSprite2d6DeleteEv
push offset aFonts
call near ptr _ZN9CTxdStore11FindTxdSlotEPKc
push eax
call near ptr _ZN9CTxdStore13RemoveTxdSlotEi
add esp, 8
mov esi, offset unk_c71adc
mov edi, 4
loc_7189e3:
mov ecx, esi
call near ptr _ZN9CSprite2d6DeleteEv
add esi, 4
dec edi
jne short loc_7189e3
push offset aPs2btns
call near ptr _ZN9CTxdStore11FindTxdSlotEPKc
push eax
call near ptr _ZN9CTxdStore13RemoveTxdSlotEi
add esp, 8
pop edi
pop esi
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
