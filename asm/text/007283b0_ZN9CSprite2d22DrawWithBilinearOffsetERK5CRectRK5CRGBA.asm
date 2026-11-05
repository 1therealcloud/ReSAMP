.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _RwEngineInstance:byte
extern _ZN9CSprite2d10maVerticesE:byte
extern _ZN9CSprite2d11SetVerticesERK5CRectRK5CRGBAS5_S5_S5_:near
extern _ZN9CSprite2d34OffsetTexCoordForBilinearFilteringEff:near
extern _im2DRenderPrimitive:near
public _ZN9CSprite2d22DrawWithBilinearOffsetERK5CRectRK5CRGBA
public loc_7283f6
public loc_728404
.text segment byte public use32 'CODE'
_ZN9CSprite2d22DrawWithBilinearOffsetERK5CRectRK5CRGBA:
push esi
push edi
mov esi, ecx
mov eax, dword ptr [esi]
mov edi, dword ptr [eax]
mov eax, dword ptr [esp + 010h]
mov ecx, dword ptr [esp + 0Ch]
push eax
push eax
push eax
push eax
push ecx
call near ptr _ZN9CSprite2d11SetVerticesERK5CRectRK5CRGBAS5_S5_S5_
fild dword ptr [edi + 010h]
add esp, 0Ch
fstp dword ptr [esp + 4]
fild dword ptr [edi + 0Ch]
fstp dword ptr [esp]
call near ptr _ZN9CSprite2d34OffsetTexCoordForBilinearFilteringEff
mov esi, dword ptr [esi]
add esp, 8
test esi, esi
jne short loc_7283f6
mov edx, dword ptr ds:[_RwEngineInstance]
push esi
push 1
call dword ptr [edx + 020h]
jmp short loc_728404
loc_7283f6:
mov eax, dword ptr [esi]
mov ecx, dword ptr ds:[_RwEngineInstance]
push eax
push 1
call dword ptr [ecx + 020h]
loc_728404:
add esp, 8
push 4
push offset _ZN9CSprite2d10maVerticesE
push 5
call near ptr _im2DRenderPrimitive
add esp, 0Ch
pop edi
pop esi
ret 8
db 090h,090h,090h
.text ends
end
