.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _Z13RwTextureReadPKcS0_:near
extern _ZN9CTxdStore11FindTxdSlotEPKc:near
extern _ZN9CTxdStore13PopCurrentTxdEv:near
extern _ZN9CTxdStore13SetCurrentTxdEiPKc:near
extern _ZN9CTxdStore14PushCurrentTxdEv:near
extern aParticle:byte
extern aWhite:byte
extern gpWhiteTexture:byte
public _ZN17CVehicleModelInfo19LoadEnvironmentMapsEv
public loc_4c87c6
.text segment byte public use32 'CODE'
_ZN17CVehicleModelInfo19LoadEnvironmentMapsEv:
push esi
push offset aParticle
call near ptr _ZN9CTxdStore11FindTxdSlotEPKc
mov esi, eax
call near ptr _ZN9CTxdStore14PushCurrentTxdEv
push esi
call near ptr _ZN9CTxdStore13SetCurrentTxdEiPKc
mov eax, dword ptr ds:[gpWhiteTexture]
add esp, 8
test eax, eax
pop esi
jne short loc_4c87c6
push 0
push offset aWhite
call near ptr _Z13RwTextureReadPKcS0_
mov dword ptr ds:[gpWhiteTexture], eax
mov byte ptr [eax + 010h], 040h
mov eax, dword ptr ds:[gpWhiteTexture]
add esp, 8
mov byte ptr [eax + 050h], 2
loc_4c87c6:
jmp near ptr _ZN9CTxdStore13PopCurrentTxdEv
db 090h,090h,090h,090h,090h
.text ends
end
