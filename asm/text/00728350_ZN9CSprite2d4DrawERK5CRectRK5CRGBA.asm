.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _RwEngineInstance:byte
extern _ZN9CSprite2d10maVerticesE:byte
extern _ZN9CSprite2d11SetVerticesERK5CRectRK5CRGBAS5_S5_S5_:near
extern _im2DRenderPrimitive:near
public _ZN9CSprite2d4DrawERK5CRectRK5CRGBA
public loc_72837d
public loc_72838a
.text segment byte public use32 'CODE'
_ZN9CSprite2d4DrawERK5CRectRK5CRGBA:
mov eax, dword ptr [esp + 8]
push esi
push eax
push eax
push eax
push eax
mov eax, dword ptr [esp + 018h]
push eax
mov esi, ecx
call near ptr _ZN9CSprite2d11SetVerticesERK5CRectRK5CRGBAS5_S5_S5_
mov eax, dword ptr [esi]
add esp, 014h
test eax, eax
pop esi
jne short loc_72837d
mov ecx, dword ptr ds:[_RwEngineInstance]
push eax
push 1
call dword ptr [ecx + 020h]
jmp short loc_72838a
loc_72837d:
mov edx, dword ptr [eax]
mov eax, dword ptr ds:[_RwEngineInstance]
push edx
push 1
call dword ptr [eax + 020h]
loc_72838a:
add esp, 8
push 4
push offset _ZN9CSprite2d10maVerticesE
push 5
call near ptr _im2DRenderPrimitive
mov ecx, dword ptr ds:[_RwEngineInstance]
push 0
push 1
call dword ptr [ecx + 020h]
add esp, 014h
ret 8
db 090h,090h
.text ends
end
