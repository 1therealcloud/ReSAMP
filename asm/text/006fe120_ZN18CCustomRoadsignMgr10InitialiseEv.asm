.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _Z12RwRasterLockP8RwRasterhi:near
extern _Z13RwTextureReadPKcS0_:near
extern _ZN18CCustomRoadsignMgr11pCharsetTexE:byte
extern _ZN9CTxdStore11FindTxdSlotEPKc:near
extern _ZN9CTxdStore13PopCurrentTxdEv:near
extern _ZN9CTxdStore13SetCurrentTxdEiPKc:near
extern _ZN9CTxdStore14PushCurrentTxdEv:near
extern _rasterRoadsignfont:byte
extern aParticle:byte
extern aRoadsignfont:byte
public _ZN18CCustomRoadsignMgr10InitialiseEv
.text segment byte public use32 'CODE'
_ZN18CCustomRoadsignMgr10InitialiseEv:
push esi
push offset aParticle
call near ptr _ZN9CTxdStore11FindTxdSlotEPKc
mov esi, eax
call near ptr _ZN9CTxdStore14PushCurrentTxdEv
push esi
call near ptr _ZN9CTxdStore13SetCurrentTxdEiPKc
push 0
push offset aRoadsignfont
call near ptr _Z13RwTextureReadPKcS0_
mov byte ptr [eax + 050h], 1
mov byte ptr [eax + 051h], 033h
mov dword ptr ds:[_ZN18CCustomRoadsignMgr11pCharsetTexE], eax
call near ptr _ZN9CTxdStore13PopCurrentTxdEv
mov eax, dword ptr ds:[_ZN18CCustomRoadsignMgr11pCharsetTexE]
mov eax, dword ptr [eax]
push 2
push 0
push eax
call near ptr _Z12RwRasterLockP8RwRasterhi
add esp, 01Ch
mov dword ptr ds:[_rasterRoadsignfont], eax
mov al, 1
pop esi
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
