.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN14CLoadingScreen11m_aSplashesE:byte
extern _ZN14CLoadingScreen9m_bActiveE:byte
extern _ZN9CSprite2d6DeleteEv:near
extern _ZN9CTxdStore11FindTxdSlotEPKc:near
extern _ZN9CTxdStore13RemoveTxdSlotEi:near
extern _ZN9CTxdStore9RemoveTxdEi:near
extern aLoadscs:byte
extern g_currFurnitureId:byte
public _ZN14CLoadingScreen8ShutdownEb
public loc_58ff20
public loc_58ff2c
public loc_58ff5a
.text segment byte public use32 'CODE'
_ZN14CLoadingScreen8ShutdownEb:
push esi
mov byte ptr ds:[_ZN14CLoadingScreen9m_bActiveE], 0
mov esi, offset _ZN14CLoadingScreen11m_aSplashesE
db 08Dh,049h,00h ; lea ecx, [ecx]
loc_58ff20:
cmp dword ptr [esi], 0
je short loc_58ff2c
mov ecx, esi
call near ptr _ZN9CSprite2d6DeleteEv
loc_58ff2c:
add esi, 4
cmp esi, offset g_currFurnitureId
jl short loc_58ff20
push offset aLoadscs
call near ptr _ZN9CTxdStore11FindTxdSlotEPKc
mov esi, eax
add esp, 4
cmp esi, -1
je short loc_58ff5a
push esi
call near ptr _ZN9CTxdStore9RemoveTxdEi
push esi
call near ptr _ZN9CTxdStore13RemoveTxdSlotEi
add esp, 8
loc_58ff5a:
pop esi
ret
db 090h,090h,090h,090h
.text ends
end
