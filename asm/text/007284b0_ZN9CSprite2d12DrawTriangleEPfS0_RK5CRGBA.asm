.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _RwEngineInstance:byte
extern _ZN9CSprite2d10maVerticesE:byte
extern _ZN9CSprite2d11SetVerticesERK5CRectRK5CRGBAS5_S5_S5_:near
extern _im2DRenderPrimitive:near
public _ZN9CSprite2d12DrawTriangleEPfS0_RK5CRGBA
public loc_7284e9
public loc_7284f7
.text segment byte public use32 'CODE'
_ZN9CSprite2d12DrawTriangleEPfS0_RK5CRGBA:
mov eax, dword ptr [esp + 014h]
mov edx, dword ptr [esp + 0Ch]
push esi
push eax
mov eax, dword ptr [esp + 010h]
mov esi, ecx
mov ecx, dword ptr [esp + 018h]
push ecx
mov ecx, dword ptr [esp + 010h]
push edx
push eax
push ecx
call near ptr _ZN9CSprite2d11SetVerticesERK5CRectRK5CRGBAS5_S5_S5_
mov eax, dword ptr [esi]
add esp, 014h
test eax, eax
pop esi
jne short loc_7284e9
mov edx, dword ptr ds:[_RwEngineInstance]
push eax
push 1
call dword ptr [edx + 020h]
jmp short loc_7284f7
loc_7284e9:
mov eax, dword ptr [eax]
mov ecx, dword ptr ds:[_RwEngineInstance]
push eax
push 1
call dword ptr [ecx + 020h]
loc_7284f7:
add esp, 8
push 4
push offset _ZN9CSprite2d10maVerticesE
push 5
call near ptr _im2DRenderPrimitive
mov edx, dword ptr ds:[_RwEngineInstance]
push 0
push 1
call dword ptr [edx + 020h]
add esp, 014h
ret 014h
db 090h,090h,090h,090h,090h
.text ends
end
