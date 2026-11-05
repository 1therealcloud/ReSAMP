.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _RwEngineInstance:byte
extern _ZN9CSprite2d10maVerticesE:byte
extern _ZN9CSprite2d11SetVerticesERK5CRectRK5CRGBAS5_S5_S5_:near
extern _im2DRenderPrimitive:near
public _ZN9CSprite2d8DrawRectERK5CRectRK5CRGBAS5_S5_S5_
.text segment byte public use32 'CODE'
_ZN9CSprite2d8DrawRectERK5CRectRK5CRGBAS5_S5_S5_:
mov eax, dword ptr ds:[_RwEngineInstance]
push 0
push 1
call dword ptr [eax + 020h]
mov ecx, dword ptr [esp + 01Ch]
mov edx, dword ptr [esp + 018h]
mov eax, dword ptr [esp + 014h]
push ecx
mov ecx, dword ptr [esp + 014h]
push edx
mov edx, dword ptr [esp + 014h]
push eax
push ecx
push edx
call near ptr _ZN9CSprite2d11SetVerticesERK5CRectRK5CRGBAS5_S5_S5_
push 4
push offset _ZN9CSprite2d10maVerticesE
push 5
call near ptr _im2DRenderPrimitive
add esp, 028h
ret
db 090h,090h,090h,090h
.text ends
end
