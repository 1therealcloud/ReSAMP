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
extern _texParticleskid:byte
extern aParticle:byte
extern aParticleskid:byte
extern unk_c799ca:byte
extern unk_c79a8a:byte
extern unk_c79bff:byte
extern unk_c7c6ff:byte
public _ZN10CSkidmarks4InitEv
public loc_720513
public loc_720530
.text segment byte public use32 'CODE'
_ZN10CSkidmarks4InitEv:
call near ptr _ZN9CTxdStore14PushCurrentTxdEv
push offset aParticle
call near ptr _ZN9CTxdStore11FindTxdSlotEPKc
push eax
call near ptr _ZN9CTxdStore13SetCurrentTxdEiPKc
push 0
push offset aParticleskid
call near ptr _Z13RwTextureReadPKcS0_
add esp, 010h
mov dword ptr ds:[_texParticleskid], eax
call near ptr _ZN9CTxdStore13PopCurrentTxdEv
mov eax, offset unk_c79bff
loc_720513:
mov byte ptr [eax - 1], 0
mov byte ptr [eax], 0
add eax, 0158h
cmp eax, offset unk_c7c6ff
jl short loc_720513
push esi
push edi
xor edi, edi
mov eax, offset unk_c799ca
nop
loc_720530:
lea ecx, [edi + edi*1]
lea edx, [ecx + 2]
lea esi, [ecx + 1]
mov word ptr [eax - 2], cx
add ecx, 3
mov word ptr [eax], dx
mov word ptr [eax + 2], si
mov word ptr [eax + 4], si
mov word ptr [eax + 6], dx
mov word ptr [eax + 8], cx
add eax, 0Ch
inc edi
cmp eax, offset unk_c79a8a
jl short loc_720530
pop edi
pop esi
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
