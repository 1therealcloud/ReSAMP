.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _RwEngineInstance:byte
extern _ZN9CSprite2d10maVerticesE:byte
extern _ZN9CSprite2d11SetVerticesEffffffffRK5CRGBAS2_S2_S2_:near
extern _im2DRenderPrimitive:near
public _ZN9CSprite2d4DrawEffffffffRK5CRGBA
public loc_728570
public loc_72857e
.text segment byte public use32 'CODE'
_ZN9CSprite2d4DrawEffffffffRK5CRGBA:
mov eax, dword ptr [esp + 024h]
mov edx, dword ptr [esp + 018h]
push esi
push eax
push eax
push eax
push eax
mov eax, dword ptr [esp + 034h]
push eax
mov eax, dword ptr [esp + 02Ch]
mov esi, ecx
mov ecx, dword ptr [esp + 034h]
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
mov eax, dword ptr [esi]
add esp, 030h
test eax, eax
pop esi
jne short loc_728570
mov edx, dword ptr ds:[_RwEngineInstance]
push eax
push 1
call dword ptr [edx + 020h]
jmp short loc_72857e
loc_728570:
mov eax, dword ptr [eax]
mov ecx, dword ptr ds:[_RwEngineInstance]
push eax
push 1
call dword ptr [ecx + 020h]
loc_72857e:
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
ret 024h
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
