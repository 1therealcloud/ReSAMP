.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _RwEngineInstance:byte
extern _Z14Im2DRenderQuadfffffff:near
extern fOne:byte
public _ZN13CShadowCamera18ShadowRasterRenderEP5RwV2d
public loc_705f9a
.text segment byte public use32 'CODE'
_ZN13CShadowCamera18ShadowRasterRenderEP5RwV2d:
sub esp, 018h
mov eax, dword ptr [esp + 01Ch]
test eax, eax
push esi
push edi
mov edi, ecx
mov dword ptr [esp + 010h], 03F547AE1h
mov dword ptr [esp + 014h], 03CA3D70Ah
mov dword ptr [esp + 018h], 03F7AE148h
mov dword ptr [esp + 01Ch], 03E2E147Bh
je short loc_705f9a
mov ecx, dword ptr [eax]
mov edx, dword ptr [eax + 4]
mov dword ptr [esp + 010h], ecx
mov ecx, dword ptr [eax + 8]
mov dword ptr [esp + 014h], edx
mov edx, dword ptr [eax + 0Ch]
mov dword ptr [esp + 018h], ecx
mov dword ptr [esp + 01Ch], edx
loc_705f9a:
mov ecx, dword ptr ds:[_RwEngineInstance]
mov eax, dword ptr [ecx]
mov esi, dword ptr [eax + 060h]
fild dword ptr [esi + 0Ch]
push 1
push 0Bh
fstp dword ptr [esp + 010h]
fild dword ptr [esi + 010h]
fstp dword ptr [esp + 02Ch]
fld dword ptr [eax + 080h]
fdivr dword ptr ds:[fOne]
fstp dword ptr [esp + 014h]
call dword ptr [ecx + 020h]
mov eax, dword ptr ds:[_RwEngineInstance]
push 2
push 0Ah
call dword ptr [eax + 020h]
mov ecx, dword ptr ds:[_RwEngineInstance]
push 2
push 9
call dword ptr [ecx + 020h]
mov edx, dword ptr [edi]
mov eax, dword ptr [edx + 060h]
mov ecx, dword ptr ds:[_RwEngineInstance]
push eax
push 1
call dword ptr [ecx + 020h]
mov edx, dword ptr [esp + 02Ch]
mov eax, dword ptr ds:[_RwEngineInstance]
fld dword ptr [eax + 018h]
add esp, 020h
push 0
push edx
sub esp, 014h
fstp dword ptr [esp + 010h]
fld dword ptr [esp + 040h]
fmul dword ptr [esp + 038h]
fstp dword ptr [esp + 0Ch]
fld dword ptr [esp + 024h]
fmul dword ptr [esp + 034h]
fstp dword ptr [esp + 8]
fld dword ptr [esp + 040h]
fmul dword ptr [esp + 030h]
fstp dword ptr [esp + 4]
fld dword ptr [esp + 024h]
fmul dword ptr [esp + 02Ch]
fstp dword ptr [esp]
call near ptr _Z14Im2DRenderQuadfffffff
mov ecx, dword ptr ds:[_RwEngineInstance]
push 6
push 0Bh
call dword ptr [ecx + 020h]
mov edx, dword ptr ds:[_RwEngineInstance]
push 5
push 0Ah
call dword ptr [edx + 020h]
add esp, 02Ch
pop edi
mov eax, esi
pop esi
add esp, 018h
ret 4
db 090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
