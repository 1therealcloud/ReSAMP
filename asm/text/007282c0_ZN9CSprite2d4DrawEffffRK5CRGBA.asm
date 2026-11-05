.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _RwEngineInstance:byte
extern _ZN9CSprite2d10maVerticesE:byte
extern _ZN9CSprite2d11SetVerticesERK5CRectRK5CRGBAS5_S5_S5_:near
extern _im2DRenderPrimitive:near
public _ZN9CSprite2d4DrawEffffRK5CRGBA
public loc_728317
public loc_728325
.text segment byte public use32 'CODE'
_ZN9CSprite2d4DrawEffffRK5CRGBA:
sub esp, 010h
mov eax, dword ptr [esp + 014h]
fld dword ptr [esp + 014h]
fadd dword ptr [esp + 01Ch]
push esi
mov dword ptr [esp + 4], eax
mov eax, dword ptr [esp + 028h]
push eax
fstp dword ptr [esp + 010h]
fld dword ptr [esp + 020h]
push eax
fadd dword ptr [esp + 02Ch]
push eax
mov esi, ecx
mov ecx, dword ptr [esp + 028h]
push eax
fstp dword ptr [esp + 018h]
lea edx, [esp + 014h]
push edx
mov dword ptr [esp + 024h], ecx
call near ptr _ZN9CSprite2d11SetVerticesERK5CRectRK5CRGBAS5_S5_S5_
mov eax, dword ptr [esi]
add esp, 014h
test eax, eax
pop esi
jne short loc_728317
push eax
mov eax, dword ptr ds:[_RwEngineInstance]
push 1
call dword ptr [eax + 020h]
jmp short loc_728325
loc_728317:
mov ecx, dword ptr [eax]
mov edx, dword ptr ds:[_RwEngineInstance]
push ecx
push 1
call dword ptr [edx + 020h]
loc_728325:
add esp, 8
push 4
push offset _ZN9CSprite2d10maVerticesE
push 5
call near ptr _im2DRenderPrimitive
mov eax, dword ptr ds:[_RwEngineInstance]
push 0
push 1
call dword ptr [eax + 020h]
add esp, 024h
ret 014h
db 090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
