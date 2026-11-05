.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _RwEngineInstance:byte
extern _ZN9CSprite2d10maVerticesE:byte
extern _ZN9CSprite2d11SetVerticesEffffffffRK5CRGBAS2_S2_S2_:near
extern _im2DRenderPrimitive:near
public _ZN9CSprite2d11DrawAnyRectEffffffffRK5CRGBAS2_S2_S2_
public loc_727d2f
public loc_727d3b
.text segment byte public use32 'CODE'
_ZN9CSprite2d11DrawAnyRectEffffffffRK5CRGBAS2_S2_S2_:
mov eax, dword ptr [esp + 020h]
mov ecx, dword ptr [esp + 01Ch]
push ebx
mov ebx, dword ptr [esp + 030h]
mov edx, dword ptr [esp + 01Ch]
push ebp
mov ebp, dword ptr [esp + 038h]
push esi
mov esi, dword ptr [esp + 030h]
push edi
mov edi, dword ptr [esp + 038h]
push ebp
push ebx
push edi
push esi
push eax
mov eax, dword ptr [esp + 038h]
push ecx
mov ecx, dword ptr [esp + 038h]
push edx
mov edx, dword ptr [esp + 038h]
push eax
mov eax, dword ptr [esp + 038h]
push ecx
mov ecx, dword ptr [esp + 038h]
push edx
push eax
push ecx
call near ptr _ZN9CSprite2d11SetVerticesEffffffffRK5CRGBAS2_S2_S2_
mov cl, byte ptr [esi + 3]
mov al, 0FFh
add esp, 030h
db 03Ah,0C8h ; cmp cl, al
jne short loc_727d2f
cmp byte ptr [edi + 3], al
jne short loc_727d2f
cmp byte ptr [ebx + 3], al
jne short loc_727d2f
cmp byte ptr [ebp + 3], al
jne short loc_727d2f
mov edx, dword ptr ds:[_RwEngineInstance]
push 0
push 0Ch
call dword ptr [edx + 020h]
jmp short loc_727d3b
loc_727d2f:
mov eax, dword ptr ds:[_RwEngineInstance]
push 1
push 0Ch
call dword ptr [eax + 020h]
loc_727d3b:
add esp, 8
push 4
push offset _ZN9CSprite2d10maVerticesE
push 5
call near ptr _im2DRenderPrimitive
add esp, 0Ch
pop edi
pop esi
pop ebp
pop ebx
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
