.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN4CHud12ReInitialiseEv:near
extern _ZN4CHud7SpritesE:byte
extern _ZN9CSprite2d10SetTextureEPcS0_:near
extern _ZN9CTxdStore10AddTxdSlotEPKcS1_b:near
extern _ZN9CTxdStore13PopCurrentTxdEv:near
extern _ZN9CTxdStore13SetCurrentTxdEiPKc:near
extern _ZN9CTxdStore14PushCurrentTxdEv:near
extern _ZN9CTxdStore6AddRefEi:near
extern _ZN9CTxdStore7LoadTxdEiPKc:near
extern aHud:byte
extern aModelsHud_txd:byte
extern unk_8d128c:byte
public _ZN4CHud10InitialiseEv
public loc_5ba890
.text segment byte public use32 'CODE'
_ZN4CHud10InitialiseEv:
push ebx
push esi
push edi
push offset aHud
call near ptr _ZN9CTxdStore10AddTxdSlotEPKcS1_b
mov esi, eax
push offset aModelsHud_txd
push esi
call near ptr _ZN9CTxdStore7LoadTxdEiPKc
push esi
call near ptr _ZN9CTxdStore6AddRefEi
call near ptr _ZN9CTxdStore14PushCurrentTxdEv
push esi
call near ptr _ZN9CTxdStore13SetCurrentTxdEiPKc
add esp, 014h
mov edi, offset _ZN4CHud7SpritesE
mov esi, offset unk_8d128c
mov ebx, 6
db 08Dh,049h,00h ; lea ecx, [ecx]
loc_5ba890:
mov eax, dword ptr [esi + 4]
mov ecx, dword ptr [esi]
push eax
push ecx
mov ecx, edi
call near ptr _ZN9CSprite2d10SetTextureEPcS0_
add esi, 8
add edi, 4
dec ebx
jne short loc_5ba890
call near ptr _ZN9CTxdStore13PopCurrentTxdEv
pop edi
pop esi
pop ebx
jmp near ptr _ZN4CHud12ReInitialiseEv
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
