.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern TempBufferRenderIndexList:byte
extern _RwEngineInstance:byte
extern _ZN7CSprite31m_bFlushSpriteBufferSwitchZTestE:byte
extern _im2DRenderIndexedPrimitive:near
extern radiosityVertexBuffer:byte
extern unk_c6a158:byte
public _ZN7CSprite17FlushSpriteBufferEv
public loc_70cf81
public loc_70cfad
.text segment byte public use32 'CODE'
_ZN7CSprite17FlushSpriteBufferEv:
mov eax, dword ptr ds:[unk_c6a158]
test eax, eax
jle near ptr loc_70cfad
mov ecx, dword ptr ds:[_ZN7CSprite31m_bFlushSpriteBufferSwitchZTestE]
test ecx, ecx
je short loc_70cf81
mov eax, dword ptr ds:[_RwEngineInstance]
push 0
push 6
call dword ptr [eax + 020h]
mov eax, dword ptr ds:[unk_c6a158]
lea ecx, [eax + eax*2]
shl ecx, 1
push ecx
push offset TempBufferRenderIndexList
lea edx, [eax*4]
push edx
push offset radiosityVertexBuffer
push 3
call near ptr _im2DRenderIndexedPrimitive
mov eax, dword ptr ds:[_RwEngineInstance]
push 1
push 6
call dword ptr [eax + 020h]
add esp, 024h
mov dword ptr ds:[unk_c6a158], 0
ret
loc_70cf81:
lea ecx, [eax + eax*2]
shl ecx, 1
push ecx
push offset TempBufferRenderIndexList
lea edx, [eax*4]
push edx
push offset radiosityVertexBuffer
push 3
call near ptr _im2DRenderIndexedPrimitive
add esp, 014h
mov dword ptr ds:[unk_c6a158], 0
loc_70cfad:
ret
db 090h,090h
.text ends
end
