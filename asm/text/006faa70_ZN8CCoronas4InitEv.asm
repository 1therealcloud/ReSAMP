.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _Z13RwTextureReadPKcS0_:near
extern _ZN8CCoronas10NumCoronasE:byte
extern _ZN9CTxdStore11FindTxdSlotEPKc:near
extern _ZN9CTxdStore13PopCurrentTxdEv:near
extern _ZN9CTxdStore13SetCurrentTxdEiPKc:near
extern _ZN9CTxdStore14PushCurrentTxdEv:near
extern _coronasAlphaNames:byte
extern _coronasTextureNames:byte
extern aParticle:byte
extern gpCoronaTexture:byte
extern unk_c3e064:byte
public _ZN8CCoronas4InitEv
public loc_6faa97
public loc_6faabe
public loc_6faae0
.text segment byte public use32 'CODE'
_ZN8CCoronas4InitEv:
push ebx
push esi
push edi
call near ptr _ZN9CTxdStore14PushCurrentTxdEv
push offset aParticle
call near ptr _ZN9CTxdStore11FindTxdSlotEPKc
push eax
call near ptr _ZN9CTxdStore13SetCurrentTxdEiPKc
add esp, 8
mov edi, offset gpCoronaTexture
xor esi, esi
mov ebx, 0Ah
loc_6faa97:
cmp dword ptr [edi], 0
jne short loc_6faabe
mov cl, byte ptr [esi + _coronasTextureNames]
test cl, cl
lea eax, [esi + _coronasTextureNames]
je short loc_6faabe
lea ecx, [esi + _coronasAlphaNames]
push ecx
push eax
call near ptr _Z13RwTextureReadPKcS0_
add esp, 8
mov dword ptr [edi], eax
loc_6faabe:
add esi, 01Ah
add edi, 4
dec ebx
jne short loc_6faa97
call near ptr _ZN9CTxdStore13PopCurrentTxdEv
pop edi
pop esi
mov eax, offset unk_c3e064
mov ecx, 040h
pop ebx
db 08Dh,0A4h,024h,00h,00h,00h,00h ; lea esp, [esp]
loc_6faae0:
mov dword ptr [eax], 0
add eax, 03Ch
dec ecx
jne short loc_6faae0
mov dword ptr ds:[_ZN8CCoronas10NumCoronasE], 0
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
