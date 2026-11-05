.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern RadarBlipSpriteFilenames:byte
extern _ZN6CRadar16RadarBlipSpritesE:byte
extern _ZN9CSprite2d10SetTextureEPc:near
extern _ZN9CTxdStore11FindTxdSlotEPKc:near
extern _ZN9CTxdStore13PopCurrentTxdEv:near
extern _ZN9CTxdStore13SetCurrentTxdEiPKc:near
extern _ZN9CTxdStore14PushCurrentTxdEv:near
extern aHud:byte
extern fRadarLoadedTilesUprX:byte
public _ZN6CRadar12LoadTexturesEv
public loc_5827f4
.text segment byte public use32 'CODE'
_ZN6CRadar12LoadTexturesEv:
push esi
push edi
call near ptr _ZN9CTxdStore14PushCurrentTxdEv
push offset aHud
call near ptr _ZN9CTxdStore11FindTxdSlotEPKc
push eax
call near ptr _ZN9CTxdStore13SetCurrentTxdEiPKc
add esp, 8
mov edi, offset _ZN6CRadar16RadarBlipSpritesE
mov esi, offset RadarBlipSpriteFilenames
loc_5827f4:
mov eax, dword ptr [esi]
push eax
mov ecx, edi
call near ptr _ZN9CSprite2d10SetTextureEPc
add esi, 8
add edi, 4
cmp esi, offset fRadarLoadedTilesUprX
jl short loc_5827f4
pop edi
pop esi
jmp near ptr _ZN9CTxdStore13PopCurrentTxdEv
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
