.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern Camera:byte
extern _RwEngineInstance:byte
extern _ZN7CSprite15m_f2DFarScreenZE:byte
extern _ZN7CSprite16m_f2DNearScreenZE:byte
extern _ZN7CSprite21m_fRecipNearClipPlaneE:byte
extern fOne:byte
public _ZN7CSprite18InitSpriteBuffer2DEv
.text segment byte public use32 'CODE'
_ZN7CSprite18InitSpriteBuffer2DEv:
mov eax, dword ptr ds:[Camera]
fld dword ptr [eax + 080h]
mov eax, dword ptr ds:[_RwEngineInstance]
fdivr dword ptr ds:[fOne]
fstp dword ptr ds:[_ZN7CSprite21m_fRecipNearClipPlaneE]
fld dword ptr [eax + 018h]
fstp dword ptr ds:[_ZN7CSprite16m_f2DNearScreenZE]
fld dword ptr [eax + 01Ch]
fstp dword ptr ds:[_ZN7CSprite15m_f2DFarScreenZE]
ret
db 090h
.text ends
end
