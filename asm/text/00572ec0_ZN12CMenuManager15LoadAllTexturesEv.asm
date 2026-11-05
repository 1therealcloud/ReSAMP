.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN10CStreaming12MakeSpaceForEi:near
extern _ZN10CStreaming24IHaveUsedStreamingMemoryEv:near
extern _ZN10CStreaming25ImGonnaUseStreamingMemoryEv:near
extern _ZN5CGame12TidyUpMemoryEbb:near
extern _ZN6CTimer4StopEv:near
extern _ZN6CTimer6UpdateEv:near
extern _ZN9CSprite2d10SetTextureEPcS0_:near
extern _ZN9CSprite2d13SetAddressingE20RwTextureAddressMode:near
extern _ZN9CTxdStore10AddTxdSlotEPKcS1_b:near
extern _ZN9CTxdStore11FindTxdSlotEPKc:near
extern _ZN9CTxdStore13PopCurrentTxdEv:near
extern _ZN9CTxdStore13SetCurrentTxdEiPKc:near
extern _ZN9CTxdStore14PushCurrentTxdEv:near
extern _ZN9CTxdStore6AddRefEi:near
extern _ZN9CTxdStore7LoadTxdEiPKc:near
extern aFrontend1:byte
extern aFrontend2:byte
extern aFrontend_pc:byte
extern aModelsFronte_0:byte
extern aModelsFronten_:byte
extern filename:byte
extern fronendpcTexNames:byte
extern frontend1TexNames:byte
extern frontend2TexNames:byte
extern frontend3TexNames:byte
extern unk_8cdff0:byte
public _ZN12CMenuManager15LoadAllTexturesEv
public loc_572f18
public loc_572f40
public loc_572faf
public loc_572fd4
public loc_57303a
public loc_573060
public loc_57309e
.text segment byte public use32 'CODE'
_ZN12CMenuManager15LoadAllTexturesEv:
push ebx
mov ebx, ecx
mov al, byte ptr [ebx + 015Ch]
test al, al
jne near ptr loc_57309e
push esi
push edi
call near ptr _ZN6CTimer4StopEv
push 021000h
call near ptr _ZN10CStreaming12MakeSpaceForEi
call near ptr _ZN10CStreaming25ImGonnaUseStreamingMemoryEv
push 1
push 0
call near ptr _ZN5CGame12TidyUpMemoryEbb
call near ptr _ZN9CTxdStore14PushCurrentTxdEv
push offset aFrontend1
call near ptr _ZN9CTxdStore11FindTxdSlotEPKc
mov esi, eax
add esp, 010h
cmp esi, -1
jne short loc_572f18
push offset aFrontend1
call near ptr _ZN9CTxdStore10AddTxdSlotEPKcS1_b
add esp, 4
mov esi, eax
loc_572f18:
push offset filename
push esi
call near ptr _ZN9CTxdStore7LoadTxdEiPKc
push esi
call near ptr _ZN9CTxdStore6AddRefEi
push esi
call near ptr _ZN9CTxdStore13SetCurrentTxdEiPKc
add esp, 010h
mov esi, offset frontend1TexNames
lea edi, [ebx + 0F8h]
db 08Dh,049h,00h ; lea ecx, [ecx]
loc_572f40:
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
cmp esi, offset frontend2TexNames
jl short loc_572f40
call near ptr _ZN9CTxdStore13PopCurrentTxdEv
call near ptr _ZN10CStreaming24IHaveUsedStreamingMemoryEv
push 03000h
call near ptr _ZN10CStreaming12MakeSpaceForEi
call near ptr _ZN10CStreaming25ImGonnaUseStreamingMemoryEv
push 1
push 0
call near ptr _ZN5CGame12TidyUpMemoryEbb
call near ptr _ZN9CTxdStore14PushCurrentTxdEv
push offset aFrontend_pc
call near ptr _ZN9CTxdStore11FindTxdSlotEPKc
mov esi, eax
add esp, 010h
cmp esi, -1
jne short loc_572faf
push offset aFrontend_pc
call near ptr _ZN9CTxdStore10AddTxdSlotEPKcS1_b
add esp, 4
mov esi, eax
loc_572faf:
push offset aModelsFronten_
push esi
call near ptr _ZN9CTxdStore7LoadTxdEiPKc
push esi
call near ptr _ZN9CTxdStore6AddRefEi
push esi
call near ptr _ZN9CTxdStore13SetCurrentTxdEiPKc
add esp, 010h
mov esi, offset fronendpcTexNames
lea edi, [ebx + 0154h]
loc_572fd4:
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
cmp esi, offset unk_8cdff0
jl short loc_572fd4
call near ptr _ZN9CTxdStore13PopCurrentTxdEv
call near ptr _ZN10CStreaming24IHaveUsedStreamingMemoryEv
push 04C000h
call near ptr _ZN10CStreaming12MakeSpaceForEi
call near ptr _ZN10CStreaming25ImGonnaUseStreamingMemoryEv
call near ptr _ZN9CTxdStore14PushCurrentTxdEv
push offset aFrontend2
call near ptr _ZN9CTxdStore11FindTxdSlotEPKc
mov esi, eax
add esp, 8
cmp esi, -1
jne short loc_57303a
push offset aFrontend2
call near ptr _ZN9CTxdStore10AddTxdSlotEPKcS1_b
add esp, 4
mov esi, eax
loc_57303a:
push offset aModelsFronte_0
push esi
call near ptr _ZN9CTxdStore7LoadTxdEiPKc
push esi
call near ptr _ZN9CTxdStore6AddRefEi
push esi
call near ptr _ZN9CTxdStore13SetCurrentTxdEiPKc
add esp, 010h
mov esi, offset frontend2TexNames
lea edi, [ebx + 012Ch]
nop
loc_573060:
mov ecx, dword ptr [esi + 4]
mov edx, dword ptr [esi]
push ecx
push edx
mov ecx, edi
call near ptr _ZN9CSprite2d10SetTextureEPcS0_
push 3
mov ecx, edi
call near ptr _ZN9CSprite2d13SetAddressingE20RwTextureAddressMode
add esi, 8
add edi, 4
cmp esi, offset frontend3TexNames
jl short loc_573060
call near ptr _ZN9CTxdStore13PopCurrentTxdEv
call near ptr _ZN10CStreaming24IHaveUsedStreamingMemoryEv
pop edi
pop esi
mov byte ptr [ebx + 015Ch], 1
pop ebx
jmp near ptr _ZN6CTimer6UpdateEv
loc_57309e:
pop ebx
ret
.text ends
end
