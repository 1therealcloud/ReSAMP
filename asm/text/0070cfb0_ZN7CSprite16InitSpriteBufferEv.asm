.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _RwEngineInstance:byte
extern _ZN7CSprite15m_f2DFarScreenZE:byte
extern _ZN7CSprite16m_f2DNearScreenZE:byte
public _ZN7CSprite16InitSpriteBufferEv
.text segment byte public use32 'CODE'
_ZN7CSprite16InitSpriteBufferEv:
mov eax, dword ptr ds:[_RwEngineInstance]
fld dword ptr [eax + 018h]
fstp dword ptr ds:[_ZN7CSprite16m_f2DNearScreenZE]
fld dword ptr [eax + 01Ch]
fstp dword ptr ds:[_ZN7CSprite15m_f2DFarScreenZE]
ret
db 090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
