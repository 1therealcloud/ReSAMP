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
extern aLockon:byte
extern aLockona:byte
extern aLockonfire:byte
extern aLockonfirea:byte
extern aParticle:byte
extern aTarget256:byte
extern aTarget256m:byte
extern gpCrossHairTex:byte
extern gpCrossHairTexFlight:byte
extern unk_c8a814:byte
extern unk_c8a840:byte
extern unk_c8a898:byte
public _ZN14CWeaponEffects4InitEv
public loc_742ae1
.text segment byte public use32 'CODE'
_ZN14CWeaponEffects4InitEv:
sub esp, 0Ch
push ebx
push esi
push edi
mov dword ptr [esp + 0Ch], 0
mov esi, dword ptr [esp + 0Ch]
mov dword ptr [esp + 010h], 0
mov edx, dword ptr [esp + 010h]
mov dword ptr [esp + 014h], 0
mov edi, dword ptr [esp + 014h]
mov eax, offset unk_c8a840
xor ecx, ecx
loc_742ae1:
mov ebx, eax
mov dword ptr [ebx], esi
mov byte ptr [eax - 8], cl
mov byte ptr [eax + 0Ch], 0FFh
mov byte ptr [eax + 0Dh], cl
mov byte ptr [eax + 0Eh], cl
mov byte ptr [eax + 0Fh], 07Fh
mov dword ptr [eax + 010h], 03F800000h
mov dword ptr [eax + 014h], ecx
mov dword ptr [eax - 4], ecx
mov byte ptr [eax + 020h], cl
mov dword ptr [eax + 01Ch], ecx
add eax, 02Ch
cmp eax, offset unk_c8a898
mov dword ptr [ebx + 4], edx
mov dword ptr [ebx + 8], edi
jl short loc_742ae1
call near ptr _ZN9CTxdStore14PushCurrentTxdEv
push offset aParticle
call near ptr _ZN9CTxdStore11FindTxdSlotEPKc
push eax
call near ptr _ZN9CTxdStore13SetCurrentTxdEiPKc
push offset aTarget256m
push offset aTarget256
call near ptr _Z13RwTextureReadPKcS0_
push offset aLockona
push offset aLockon
mov dword ptr ds:[gpCrossHairTex], eax
call near ptr _Z13RwTextureReadPKcS0_
push offset aLockonfirea
push offset aLockonfire
mov dword ptr ds:[gpCrossHairTexFlight], eax
call near ptr _Z13RwTextureReadPKcS0_
add esp, 020h
pop edi
pop esi
mov dword ptr ds:[unk_c8a814], eax
pop ebx
add esp, 0Ch
jmp near ptr _ZN9CTxdStore13PopCurrentTxdEv
db 090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
