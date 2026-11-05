.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _RwEngineInstance:byte
extern _ZN9CSprite2d10maVerticesE:byte
extern _ZN9CSprite2d11SetVerticesERK5CRectRK5CRGBAS5_S5_S5_:near
extern _im2DRenderPrimitive:near
public _ZN9CSprite2d11DrawRectXLUERK5CRectRK5CRGBAS5_S5_S5_
.text segment byte public use32 'CODE'
_ZN9CSprite2d11DrawRectXLUERK5CRectRK5CRGBAS5_S5_S5_:
mov eax, dword ptr [esp + 014h]
mov ecx, dword ptr [esp + 010h]
mov edx, dword ptr [esp + 0Ch]
push eax
mov eax, dword ptr [esp + 0Ch]
push ecx
mov ecx, dword ptr [esp + 0Ch]
push edx
push eax
push ecx
call near ptr _ZN9CSprite2d11SetVerticesERK5CRectRK5CRGBAS5_S5_S5_
mov edx, dword ptr ds:[_RwEngineInstance]
push 0
push 1
call dword ptr [edx + 020h]
mov eax, dword ptr ds:[_RwEngineInstance]
push 1
push 0Ch
call dword ptr [eax + 020h]
mov ecx, dword ptr ds:[_RwEngineInstance]
push 5
push 0Ah
call dword ptr [ecx + 020h]
mov edx, dword ptr ds:[_RwEngineInstance]
push 6
push 0Bh
call dword ptr [edx + 020h]
push 4
push offset _ZN9CSprite2d10maVerticesE
push 5
call near ptr _im2DRenderPrimitive
add esp, 040h
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
