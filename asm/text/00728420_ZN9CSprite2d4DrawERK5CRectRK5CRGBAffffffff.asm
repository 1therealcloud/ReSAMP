.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _RwEngineInstance:byte
extern _ZN9CSprite2d10maVerticesE:byte
extern _ZN9CSprite2d11SetVerticesERK5CRectRK5CRGBAS5_S5_S5_ffffffff:near
extern _im2DRenderPrimitive:near
public _ZN9CSprite2d4DrawERK5CRectRK5CRGBAffffffff
public loc_728474
public loc_728482
.text segment byte public use32 'CODE'
_ZN9CSprite2d4DrawERK5CRectRK5CRGBAffffffff:
mov eax, dword ptr [esp + 028h]
mov edx, dword ptr [esp + 020h]
push esi
push eax
mov eax, dword ptr [esp + 024h]
mov esi, ecx
mov ecx, dword ptr [esp + 02Ch]
push ecx
mov ecx, dword ptr [esp + 024h]
push edx
mov edx, dword ptr [esp + 024h]
push eax
mov eax, dword ptr [esp + 024h]
push ecx
mov ecx, dword ptr [esp + 024h]
push edx
mov edx, dword ptr [esp + 020h]
push eax
mov eax, dword ptr [esp + 028h]
push ecx
push eax
push eax
push eax
push eax
push edx
call near ptr _ZN9CSprite2d11SetVerticesERK5CRectRK5CRGBAS5_S5_S5_ffffffff
mov eax, dword ptr [esi]
add esp, 034h
test eax, eax
pop esi
jne short loc_728474
push eax
mov eax, dword ptr ds:[_RwEngineInstance]
push 1
call dword ptr [eax + 020h]
jmp short loc_728482
loc_728474:
mov ecx, dword ptr [eax]
mov edx, dword ptr ds:[_RwEngineInstance]
push ecx
push 1
call dword ptr [edx + 020h]
loc_728482:
add esp, 8
push 4
push offset _ZN9CSprite2d10maVerticesE
push 5
call near ptr _im2DRenderPrimitive
mov eax, dword ptr ds:[_RwEngineInstance]
push 0
push 1
call dword ptr [eax + 020h]
add esp, 014h
ret 028h
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
