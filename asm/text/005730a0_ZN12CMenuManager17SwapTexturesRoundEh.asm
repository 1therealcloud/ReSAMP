.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN10CStreaming12MakeSpaceForEi:near
extern _ZN10CStreaming24IHaveUsedStreamingMemoryEv:near
extern _ZN10CStreaming25ImGonnaUseStreamingMemoryEv:near
extern _ZN9CSprite2d10SetTextureEPcS0_:near
extern _ZN9CSprite2d13SetAddressingE20RwTextureAddressMode:near
extern _ZN9CSprite2d6DeleteEv:near
extern _ZN9CTxdStore10AddTxdSlotEPKcS1_b:near
extern _ZN9CTxdStore11FindTxdSlotEPKc:near
extern _ZN9CTxdStore13PopCurrentTxdEv:near
extern _ZN9CTxdStore13SetCurrentTxdEiPKc:near
extern _ZN9CTxdStore14PushCurrentTxdEv:near
extern _ZN9CTxdStore6AddRefEi:near
extern _ZN9CTxdStore7LoadTxdEiPKc:near
extern _ZN9CTxdStore9RemoveTxdEi:near
extern aFrontend2:byte
extern aFrontend3:byte
extern aModelsFronten2:byte
extern aModelsFronten3:byte
extern fronendpcTexNames:byte
extern frontend2TexNames:byte
extern frontend3TexNames:byte
extern unk_ba8268:byte
public _ZN12CMenuManager17SwapTexturesRoundEh
public loc_5730f2
public loc_57313c
public loc_573161
public loc_573197
public loc_5731b1
public loc_5731fb
public loc_573220
public loc_573252
.text segment byte public use32 'CODE'
_ZN12CMenuManager17SwapTexturesRoundEh:
mov al, byte ptr [esp + 4]
push ebx
mov ebx, ecx
cmp byte ptr ds:[unk_ba8268], al
je near ptr loc_573252
test al, al
push ebp
push esi
push edi
mov byte ptr ds:[unk_ba8268], al
jne near ptr loc_573197
push offset aFrontend3
call near ptr _ZN9CTxdStore11FindTxdSlotEPKc
add esp, 4
test eax, eax
je near ptr loc_573197
push offset aFrontend3
call near ptr _ZN9CTxdStore11FindTxdSlotEPKc
add esp, 4
mov ebp, eax
lea esi, [ebx + 014Ch]
mov edi, 2
loc_5730f2:
mov ecx, esi
call near ptr _ZN9CSprite2d6DeleteEv
add esi, 4
dec edi
jne short loc_5730f2
push ebp
call near ptr _ZN9CTxdStore9RemoveTxdEi
push 04C000h
call near ptr _ZN10CStreaming12MakeSpaceForEi
call near ptr _ZN10CStreaming25ImGonnaUseStreamingMemoryEv
call near ptr _ZN9CTxdStore14PushCurrentTxdEv
push offset aFrontend2
call near ptr _ZN9CTxdStore11FindTxdSlotEPKc
mov esi, eax
add esp, 0Ch
cmp esi, -1
jne short loc_57313c
push offset aFrontend2
call near ptr _ZN9CTxdStore10AddTxdSlotEPKcS1_b
add esp, 4
mov esi, eax
loc_57313c:
push offset aModelsFronten2
push esi
call near ptr _ZN9CTxdStore7LoadTxdEiPKc
push esi
call near ptr _ZN9CTxdStore6AddRefEi
push esi
call near ptr _ZN9CTxdStore13SetCurrentTxdEiPKc
add esp, 010h
mov esi, offset frontend2TexNames
lea edi, [ebx + 012Ch]
loc_573161:
mov eax, dword ptr [esi + 4]
mov ecx, dword ptr [esi]
push eax
push ecx
mov ecx, edi
call near ptr _ZN9CSprite2d10SetTextureEPcS0_
push 3
mov ecx, edi
call near ptr _ZN9CSprite2d13SetAddressingE20RwTextureAddressMode
add esi, 8
add edi, 4
cmp esi, offset frontend3TexNames
jl short loc_573161
call near ptr _ZN9CTxdStore13PopCurrentTxdEv
call near ptr _ZN10CStreaming24IHaveUsedStreamingMemoryEv
pop edi
pop esi
pop ebp
pop ebx
ret 4
loc_573197:
push offset aFrontend2
call near ptr _ZN9CTxdStore11FindTxdSlotEPKc
add esp, 4
mov ebp, eax
lea esi, [ebx + 012Ch]
mov edi, 8
loc_5731b1:
mov ecx, esi
call near ptr _ZN9CSprite2d6DeleteEv
add esi, 4
dec edi
jne short loc_5731b1
push ebp
call near ptr _ZN9CTxdStore9RemoveTxdEi
push 06800h
call near ptr _ZN10CStreaming12MakeSpaceForEi
call near ptr _ZN10CStreaming25ImGonnaUseStreamingMemoryEv
call near ptr _ZN9CTxdStore14PushCurrentTxdEv
push offset aFrontend3
call near ptr _ZN9CTxdStore11FindTxdSlotEPKc
mov esi, eax
add esp, 0Ch
cmp esi, -1
jne short loc_5731fb
push offset aFrontend3
call near ptr _ZN9CTxdStore10AddTxdSlotEPKcS1_b
add esp, 4
mov esi, eax
loc_5731fb:
push offset aModelsFronten3
push esi
call near ptr _ZN9CTxdStore7LoadTxdEiPKc
push esi
call near ptr _ZN9CTxdStore6AddRefEi
push esi
call near ptr _ZN9CTxdStore13SetCurrentTxdEiPKc
add esp, 010h
mov esi, offset frontend3TexNames
lea edi, [ebx + 014Ch]
loc_573220:
mov edx, dword ptr [esi + 4]
mov eax, dword ptr [esi]
push edx
push eax
mov ecx, edi
call near ptr _ZN9CSprite2d10SetTextureEPcS0_
push 3
mov ecx, edi
call near ptr _ZN9CSprite2d13SetAddressingE20RwTextureAddressMode
add esi, 8
add edi, 4
cmp esi, offset fronendpcTexNames
jl short loc_573220
call near ptr _ZN9CTxdStore13PopCurrentTxdEv
call near ptr _ZN10CStreaming24IHaveUsedStreamingMemoryEv
pop edi
pop esi
pop ebp
loc_573252:
pop ebx
ret 4
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
