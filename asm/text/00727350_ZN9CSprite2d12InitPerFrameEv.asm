.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern Camera:byte
extern _RwEngineInstance:byte
extern _ZN9CSprite2d11NearScreenZE:byte
extern _ZN9CSprite2d13RecipNearClipE:byte
extern _ZN9CSprite2d15nextBufferIndexE:byte
extern _ZN9CSprite2d16nextBufferVertexE:byte
extern fOne:byte
public _ZN9CSprite2d12InitPerFrameEv
.text segment byte public use32 'CODE'
_ZN9CSprite2d12InitPerFrameEv:
xor eax, eax
mov dword ptr ds:[_ZN9CSprite2d16nextBufferVertexE], eax
mov dword ptr ds:[_ZN9CSprite2d15nextBufferIndexE], eax
mov eax, dword ptr ds:[Camera]
fld dword ptr [eax + 080h]
mov ecx, dword ptr ds:[_RwEngineInstance]
fdivr dword ptr ds:[fOne]
fstp dword ptr ds:[_ZN9CSprite2d13RecipNearClipE]
fld dword ptr [ecx + 018h]
fstp dword ptr ds:[_ZN9CSprite2d11NearScreenZE]
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
