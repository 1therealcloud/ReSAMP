.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _Z13RpClumpCreatev:near
extern _Z16RpClumpAddAtomicP7RpClumpP8RpAtomic:near
extern _Z18RwFrameSetIdentityP7RwFrame:near
extern _ZN10C3dMarkers14m_angleDiamondE:byte
extern _ZN10C3dMarkers15m_pRpClumpArrayE:byte
extern _ZN10C3dMarkers16NumActiveMarkersE:byte
extern _ZN10CModelInfo12GetModelInfoEPKcPi:near
extern _ZN10CStreaming12RequestModelEii:near
extern _ZN10CStreaming22LoadAllRequestedModelsEb:near
extern _ZN14CBaseModelInfo6AddRefEv:near
extern _ZN8CFileMgr9ChangeDirEPKc:near
extern _ZN9CTxdStore11FindTxdSlotEPKc:near
extern _ZN9CTxdStore13PopCurrentTxdEv:near
extern _ZN9CTxdStore13SetCurrentTxdEiPKc:near
extern _ZN9CTxdStore14PushCurrentTxdEv:near
extern aCylinder:byte
extern aDiamond_3:byte
extern aHoop:byte
extern aParticle:byte
extern unk_859f7c:byte
extern unk_c7c6e0:byte
extern unk_c7c6ec:byte
extern unk_c7c6f0:byte
extern unk_c7c6f4:byte
extern unk_c7dda8:byte
extern unk_c7f1a8:byte
public _ZN10C3dMarkers4InitEv
public loc_724e71
.text segment byte public use32 'CODE'
_ZN10C3dMarkers4InitEv:
sub esp, 010h
push ebx
push ebp
push esi
mov dword ptr [esp + 014h], 0
mov esi, dword ptr [esp + 014h]
push edi
mov dword ptr [esp + 014h], 0
mov dword ptr [esp + 01Ch], 0
mov eax, offset unk_c7dda8
xor ebx, ebx
mov dl, 0FFh
mov ecx, 03F800000h
loc_724e71:
mov ebp, dword ptr [esp + 014h]
lea edi, [eax + 040h]
mov dword ptr [edi], ebp
mov ebp, dword ptr [esp + 01Ch]
mov dword ptr [eax - 8], ebx
mov word ptr [eax], 0101h
mov byte ptr [eax + 2], bl
mov byte ptr [eax + 3], bl
mov dword ptr [eax + 4], ebx
mov byte ptr [eax + 8], dl
mov byte ptr [eax + 9], dl
mov byte ptr [eax + 0Ah], dl
mov byte ptr [eax + 0Bh], dl
mov word ptr [eax + 0Ch], 0400h
mov word ptr [eax + 0Eh], 5
mov dword ptr [eax + 010h], ebx
mov dword ptr [eax + 014h], 03E800000h
mov dword ptr [eax + 018h], ecx
mov dword ptr [eax + 01Ch], ecx
mov dword ptr [eax + 020h], ecx
mov dword ptr [eax + 024h], ebx
mov dword ptr [eax + 028h], ebx
mov dword ptr [eax + 02Ch], ebx
mov dword ptr [eax + 030h], ecx
mov word ptr [eax + 034h], 07530h
mov dword ptr [eax + 03Ch], 0477FFF00h
add eax, 0A0h
cmp eax, offset unk_c7f1a8
mov dword ptr [edi + 4], esi
mov dword ptr [edi + 8], ebp
jl short loc_724e71
xor eax, eax
mov ecx, 7
mov edi, offset _ZN10C3dMarkers15m_pRpClumpArrayE
push offset aParticle
rep stosd
mov dword ptr ds:[_ZN10C3dMarkers16NumActiveMarkersE], ebx
mov dword ptr ds:[_ZN10C3dMarkers14m_angleDiamondE], eax
call near ptr _ZN9CTxdStore11FindTxdSlotEPKc
mov esi, eax
call near ptr _ZN9CTxdStore14PushCurrentTxdEv
push esi
call near ptr _ZN9CTxdStore13SetCurrentTxdEiPKc
push offset unk_859f7c
call near ptr _ZN8CFileMgr9ChangeDirEPKc
lea eax, [esp + 01Ch]
push eax
push offset aCylinder
call near ptr _ZN10CModelInfo12GetModelInfoEPKcPi
mov ecx, dword ptr [esp + 024h]
push 2
push ecx
mov esi, eax
call near ptr _ZN10CStreaming12RequestModelEii
push ebx
call near ptr _ZN10CStreaming22LoadAllRequestedModelsEb
mov edx, dword ptr [esi]
add esp, 020h
mov ecx, esi
call dword ptr [edx + 02Ch]
mov ecx, esi
mov edi, eax
call near ptr _ZN14CBaseModelInfo6AddRefEv
call near ptr _Z13RpClumpCreatev
mov ebp, dword ptr [edi + 4]
push ebp
mov esi, eax
call near ptr _Z18RwFrameSetIdentityP7RwFrame
push edi
push esi
call near ptr _Z16RpClumpAddAtomicP7RpClumpP8RpAtomic
lea eax, [esp + 01Ch]
push eax
mov dword ptr [esi + 4], ebp
push offset aHoop
mov dword ptr ds:[unk_c7c6e0], esi
call near ptr _ZN10CModelInfo12GetModelInfoEPKcPi
mov ecx, dword ptr [esp + 024h]
push 2
push ecx
mov esi, eax
call near ptr _ZN10CStreaming12RequestModelEii
push ebx
call near ptr _ZN10CStreaming22LoadAllRequestedModelsEb
mov edx, dword ptr [esi]
add esp, 020h
mov ecx, esi
call dword ptr [edx + 02Ch]
mov ecx, esi
mov edi, eax
call near ptr _ZN14CBaseModelInfo6AddRefEv
call near ptr _Z13RpClumpCreatev
mov ebp, dword ptr [edi + 4]
push ebp
mov esi, eax
call near ptr _Z18RwFrameSetIdentityP7RwFrame
push edi
push esi
call near ptr _Z16RpClumpAddAtomicP7RpClumpP8RpAtomic
lea eax, [esp + 01Ch]
push eax
mov dword ptr [esi + 4], ebp
push offset aDiamond_3
mov dword ptr ds:[unk_c7c6ec], esi
call near ptr _ZN10CModelInfo12GetModelInfoEPKcPi
mov ecx, dword ptr [esp + 024h]
push 2
push ecx
mov esi, eax
call near ptr _ZN10CStreaming12RequestModelEii
push ebx
call near ptr _ZN10CStreaming22LoadAllRequestedModelsEb
mov edx, dword ptr [esi]
add esp, 020h
mov ecx, esi
call dword ptr [edx + 02Ch]
mov ecx, esi
mov edi, eax
call near ptr _ZN14CBaseModelInfo6AddRefEv
call near ptr _Z13RpClumpCreatev
mov ebx, dword ptr [edi + 4]
push ebx
mov esi, eax
call near ptr _Z18RwFrameSetIdentityP7RwFrame
push edi
push esi
call near ptr _Z16RpClumpAddAtomicP7RpClumpP8RpAtomic
add esp, 0Ch
mov dword ptr [esi + 4], ebx
pop edi
mov dword ptr ds:[_ZN10C3dMarkers15m_pRpClumpArrayE], esi
mov dword ptr ds:[unk_c7c6f4], esi
mov dword ptr ds:[unk_c7c6f0], esi
pop esi
pop ebp
pop ebx
add esp, 010h
jmp near ptr _ZN9CTxdStore13PopCurrentTxdEv
db 090h,090h,090h,090h
.text ends
end
