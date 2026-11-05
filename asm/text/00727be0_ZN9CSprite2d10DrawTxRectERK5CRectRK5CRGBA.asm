.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN9CSprite2d10maVerticesE:byte
extern _ZN9CSprite2d11SetVerticesERK5CRectRK5CRGBAS5_S5_S5_:near
extern _im2DRenderPrimitive:near
public _ZN9CSprite2d10DrawTxRectERK5CRectRK5CRGBA
.text segment byte public use32 'CODE'
_ZN9CSprite2d10DrawTxRectERK5CRectRK5CRGBA:
mov eax, dword ptr [esp + 8]
push eax
push eax
push eax
push eax
mov eax, dword ptr [esp + 014h]
push eax
call near ptr _ZN9CSprite2d11SetVerticesERK5CRectRK5CRGBAS5_S5_S5_
push 4
push offset _ZN9CSprite2d10maVerticesE
push 5
call near ptr _im2DRenderPrimitive
add esp, 020h
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
