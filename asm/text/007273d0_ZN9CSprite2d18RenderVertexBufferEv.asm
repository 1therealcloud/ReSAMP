.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern TempBufferRenderIndexList:byte
extern _RwEngineInstance:byte
extern _ZN9CSprite2d15nextBufferIndexE:byte
extern _ZN9CSprite2d16nextBufferVertexE:byte
extern _im2DRenderIndexedPrimitive:near
extern radiosityVertexBuffer:byte
public _ZN9CSprite2d18RenderVertexBufferEv
public loc_72741b
.text segment byte public use32 'CODE'
_ZN9CSprite2d18RenderVertexBufferEv:
mov eax, dword ptr ds:[_ZN9CSprite2d16nextBufferVertexE]
test eax, eax
jle short loc_72741b
mov eax, dword ptr ds:[_RwEngineInstance]
push 2
push 9
call dword ptr [eax + 020h]
mov ecx, dword ptr ds:[_ZN9CSprite2d15nextBufferIndexE]
mov edx, dword ptr ds:[_ZN9CSprite2d16nextBufferVertexE]
push ecx
push offset TempBufferRenderIndexList
push edx
push offset radiosityVertexBuffer
push 3
call near ptr _im2DRenderIndexedPrimitive
add esp, 01Ch
mov dword ptr ds:[_ZN9CSprite2d16nextBufferVertexE], 0
mov dword ptr ds:[_ZN9CSprite2d15nextBufferIndexE], 0
loc_72741b:
ret
db 090h,090h,090h,090h
.text ends
end
