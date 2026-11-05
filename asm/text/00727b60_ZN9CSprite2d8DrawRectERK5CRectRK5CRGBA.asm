.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _RwEngineInstance:byte
extern _ZN9CSprite2d10maVerticesE:byte
extern _ZN9CSprite2d11SetVerticesERK5CRectRK5CRGBAS5_S5_S5_:near
extern _im2DRenderPrimitive:near
public _ZN9CSprite2d8DrawRectERK5CRectRK5CRGBA
public loc_727b99
public loc_727ba5
.text segment byte public use32 'CODE'
_ZN9CSprite2d8DrawRectERK5CRectRK5CRGBA:
mov eax, dword ptr ds:[_RwEngineInstance]
push esi
push 0
push 1
call dword ptr [eax + 020h]
mov esi, dword ptr [esp + 014h]
mov ecx, dword ptr [esp + 010h]
push esi
push esi
push esi
push esi
push ecx
call near ptr _ZN9CSprite2d11SetVerticesERK5CRectRK5CRGBAS5_S5_S5_
mov al, byte ptr [esi + 3]
add esp, 01Ch
cmp al, 0FFh
pop esi
jne short loc_727b99
mov edx, dword ptr ds:[_RwEngineInstance]
push 0
push 0Ch
call dword ptr [edx + 020h]
jmp short loc_727ba5
loc_727b99:
mov eax, dword ptr ds:[_RwEngineInstance]
push 1
push 0Ch
call dword ptr [eax + 020h]
loc_727ba5:
add esp, 8
push 4
push offset _ZN9CSprite2d10maVerticesE
push 5
call near ptr _im2DRenderPrimitive
mov ecx, dword ptr ds:[_RwEngineInstance]
add esp, 0Ch
mov dword ptr [esp + 8], 0
mov dword ptr [esp + 4], 0Ch
jmp dword ptr [ecx + 020h]
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
