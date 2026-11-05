.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _RwEngineInstance:byte
extern _ZN9CSprite2d10maVerticesE:byte
extern _ZN9CSprite2d11SetVerticesEffffffffRK5CRGBAS2_S2_S2_:near
extern _im2DRenderPrimitive:near
public _ZN9CSprite2d13Draw2DPolygonEffffffffRK5CRGBA
public loc_728619
public loc_728626
.text segment byte public use32 'CODE'
_ZN9CSprite2d13Draw2DPolygonEffffffffRK5CRGBA:
mov eax, dword ptr [esp + 020h]
mov ecx, dword ptr [esp + 01Ch]
mov edx, dword ptr [esp + 018h]
push esi
mov esi, dword ptr [esp + 028h]
push esi
push esi
push esi
push esi
push eax
mov eax, dword ptr [esp + 02Ch]
push ecx
mov ecx, dword ptr [esp + 02Ch]
push edx
mov edx, dword ptr [esp + 02Ch]
push eax
mov eax, dword ptr [esp + 02Ch]
push ecx
mov ecx, dword ptr [esp + 02Ch]
push edx
push eax
push ecx
call near ptr _ZN9CSprite2d11SetVerticesEffffffffRK5CRGBAS2_S2_S2_
mov edx, dword ptr ds:[_RwEngineInstance]
push 0
push 1
call dword ptr [edx + 020h]
mov eax, dword ptr ds:[_RwEngineInstance]
push 1
push 7
call dword ptr [eax + 020h]
mov al, byte ptr [esi + 3]
add esp, 040h
cmp al, 0FFh
pop esi
jne short loc_728619
mov ecx, dword ptr ds:[_RwEngineInstance]
push 0
push 0Ch
call dword ptr [ecx + 020h]
jmp short loc_728626
loc_728619:
mov edx, dword ptr ds:[_RwEngineInstance]
push 1
push 0Ch
call dword ptr [edx + 020h]
loc_728626:
add esp, 8
push 4
push offset _ZN9CSprite2d10maVerticesE
push 5
call near ptr _im2DRenderPrimitive
add esp, 0Ch
ret
db 090h,090h,090h,090h,090h
.text ends
end
