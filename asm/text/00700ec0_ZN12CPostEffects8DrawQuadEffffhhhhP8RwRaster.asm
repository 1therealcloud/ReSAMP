.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _RwEngineInstance:byte
extern _im2DRenderPrimitive:near
extern postfxQuad:byte
extern unk_c40150:byte
extern unk_c401dc:byte
extern unk_c401e0:byte
extern unk_c401e8:byte
extern unk_c401f4:byte
extern unk_c401f8:byte
extern unk_c401fc:byte
extern unk_c40204:byte
extern unk_c40210:byte
extern unk_c40214:byte
extern unk_c40218:byte
extern unk_c40220:byte
extern unk_c4022c:byte
extern unk_c40230:byte
extern unk_c40234:byte
extern unk_c4023c:byte
public _ZN12CPostEffects8DrawQuadEffffhhhhP8RwRaster
.text segment byte public use32 'CODE'
_ZN12CPostEffects8DrawQuadEffffhhhhP8RwRaster:
mov eax, dword ptr [esp + 024h]
mov ecx, dword ptr ds:[_RwEngineInstance]
push eax
push 1
call dword ptr [ecx + 020h]
fld dword ptr [esp + 0Ch]
mov eax, dword ptr [esp + 010h]
fadd dword ptr [esp + 014h]
mov edx, dword ptr [esp + 0Ch]
mov ecx, dword ptr ds:[unk_c40150]
mov dword ptr ds:[unk_c401dc], eax
fst dword ptr ds:[unk_c401f4]
fld dword ptr [esp + 010h]
xor eax, eax
mov ah, byte ptr [esp + 028h]
fadd dword ptr [esp + 018h]
mov dword ptr ds:[postfxQuad], edx
movzx edx, byte ptr [esp + 020h]
mov dword ptr ds:[unk_c401e0], ecx
fst dword ptr ds:[unk_c40214]
movzx ecx, byte ptr [esp + 024h]
fxch st(1)
fstp dword ptr ds:[unk_c4022c]
mov al, byte ptr [esp + 01Ch]
fstp dword ptr ds:[unk_c40230]
push 4
push offset postfxQuad
push 4
shl eax, 8
or eax, edx
mov edx, dword ptr [esp + 01Ch]
shl eax, 8
or eax, ecx
mov ecx, dword ptr ds:[unk_c40150]
mov dword ptr ds:[unk_c401f8], edx
mov edx, dword ptr [esp + 018h]
mov dword ptr ds:[unk_c40210], edx
mov edx, ecx
mov dword ptr ds:[unk_c401e8], eax
mov dword ptr ds:[unk_c401fc], ecx
mov dword ptr ds:[unk_c40204], eax
mov dword ptr ds:[unk_c40218], ecx
mov dword ptr ds:[unk_c40220], eax
mov dword ptr ds:[unk_c40234], edx
mov dword ptr ds:[unk_c4023c], eax
call near ptr _im2DRenderPrimitive
add esp, 014h
ret
db 090h,090h,090h,090h,090h
.text ends
end
