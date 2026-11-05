.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern TempBufferRenderIndexList:byte
extern _ZN9CSprite2d11SetVerticesEP12RwD3D9VertexRK5CRectRK5CRGBAS7_S7_S7_ffffffff:near
extern _ZN9CSprite2d15nextBufferIndexE:byte
extern _ZN9CSprite2d16nextBufferVertexE:byte
extern _ZN9CSprite2d18RenderVertexBufferEv:near
extern radiosityVertexBuffer:byte
extern unk_c4b95a:byte
extern unk_c4b95c:byte
extern unk_c4b95e:byte
extern unk_c4b960:byte
extern unk_c4b962:byte
public _ZN9CSprite2d11AddToBufferERK5CRectRK5CRGBAffffffff
public loc_7282ae
public loc_7282b3
.text segment byte public use32 'CODE'
_ZN9CSprite2d11AddToBufferERK5CRectRK5CRGBAffffffff:
mov eax, dword ptr [esp + 028h]
mov ecx, dword ptr [esp + 024h]
mov edx, dword ptr [esp + 020h]
push esi
push eax
mov eax, dword ptr [esp + 024h]
push ecx
mov ecx, dword ptr [esp + 024h]
mov esi, dword ptr ds:[_ZN9CSprite2d16nextBufferVertexE]
push edx
mov edx, dword ptr [esp + 024h]
push eax
mov eax, dword ptr [esp + 024h]
push ecx
mov ecx, dword ptr [esp + 024h]
push edx
push eax
mov eax, dword ptr [esp + 028h]
mov edx, dword ptr [esp + 024h]
push ecx
push eax
push eax
push eax
push eax
mov eax, esi
imul eax, eax, 01Ch
push edx
add eax, offset radiosityVertexBuffer
push eax
call near ptr _ZN9CSprite2d11SetVerticesEP12RwD3D9VertexRK5CRectRK5CRGBAS7_S7_S7_ffffffff
mov eax, dword ptr ds:[_ZN9CSprite2d15nextBufferIndexE]
lea ecx, [esi + 1]
mov word ptr [eax*2 + unk_c4b95a], cx
lea ecx, [esi + 2]
lea edx, [esi + 3]
mov word ptr [eax*2 + TempBufferRenderIndexList], si
mov word ptr [eax*2 + unk_c4b960], si
add esi, 4
add esp, 038h
mov word ptr [eax*2 + unk_c4b95c], cx
mov word ptr [eax*2 + unk_c4b95e], dx
mov word ptr [eax*2 + unk_c4b962], cx
add eax, 6
mov dword ptr ds:[_ZN9CSprite2d16nextBufferVertexE], esi
cmp esi, 05FCh
mov dword ptr ds:[_ZN9CSprite2d15nextBufferIndexE], eax
pop esi
jg short loc_7282ae
cmp eax, 0FFAh
jle short loc_7282b3
loc_7282ae:
jmp near ptr _ZN9CSprite2d18RenderVertexBufferEv
loc_7282b3:
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
