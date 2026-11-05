.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _RwEngineInstance:byte
extern _ZN7CSprite14Set4Vertices2DEP12RwD3D9VertexffffffffRK5CRGBAS4_S4_S4_:near
extern _im2DRenderPrimitive:near
extern vertices:byte
public _ZN7CSprite37RenderOneXLUSprite2D_Rotate_DimensionEffffRK6RwRGBAsfh
.text segment byte public use32 'CODE'
_ZN7CSprite37RenderOneXLUSprite2D_Rotate_DimensionEffffRK6RwRGBAsfh:
fld dword ptr [esp + 01Ch]
movsx eax, word ptr [esp + 018h]
fsin
mov ecx, dword ptr [esp + 014h]
movzx edx, byte ptr [ecx]
fld dword ptr [esp + 01Ch]
imul edx, eax
fcos
sar edx, 8
mov byte ptr [esp + 018h], dl
movzx edx, byte ptr [ecx + 1]
movzx ecx, byte ptr [ecx + 2]
imul edx, eax
fld st(1)
imul ecx, eax
fmul dword ptr [esp + 0Ch]
sar edx, 8
mov byte ptr [esp + 019h], dl
mov dl, byte ptr [esp + 020h]
fstp dword ptr [esp + 020h]
sar ecx, 8
fld dword ptr [esp + 010h]
lea eax, [esp + 018h]
fmul st(0), st(1)
push eax
mov byte ptr [esp + 01Eh], cl
lea ecx, [esp + 01Ch]
fstp dword ptr [esp + 018h]
push ecx
mov byte ptr [esp + 023h], dl
fmul dword ptr [esp + 014h]
lea edx, [esp + 020h]
fld dword ptr [esp + 0Ch]
push edx
lea eax, [esp + 024h]
fsub st(0), st(1)
push eax
fxch st(2)
sub esp, 020h
fmul dword ptr [esp + 040h]
fstp dword ptr [esp + 04Ch]
fld dword ptr [esp + 038h]
fsub dword ptr [esp + 044h]
fld dword ptr [esp + 044h]
fadd dword ptr [esp + 050h]
fadd dword ptr [esp + 038h]
fstp dword ptr [esp + 01Ch]
fld dword ptr [esp + 04Ch]
fadd st(0), st(3)
fstp dword ptr [esp + 018h]
fld dword ptr [esp + 050h]
fadd st(0), st(1)
fstp dword ptr [esp + 014h]
fxch st(2)
fsub dword ptr [esp + 04Ch]
fstp dword ptr [esp + 010h]
fld dword ptr [esp + 044h]
fadd dword ptr [esp + 038h]
fsub dword ptr [esp + 050h]
fstp dword ptr [esp + 0Ch]
fld dword ptr [esp + 04Ch]
fadd st(0), st(1)
fadd dword ptr [esp + 034h]
fstp dword ptr [esp + 8]
fxch st(1)
fsub dword ptr [esp + 050h]
fstp dword ptr [esp + 4]
fadd dword ptr [esp + 034h]
fsub dword ptr [esp + 04Ch]
fstp dword ptr [esp]
push offset vertices
call near ptr _ZN7CSprite14Set4Vertices2DEP12RwD3D9VertexffffffffRK5CRGBAS4_S4_S4_
mov ecx, dword ptr ds:[_RwEngineInstance]
push 0
push 6
call dword ptr [ecx + 020h]
push 4
push offset vertices
push 5
call near ptr _im2DRenderPrimitive
mov edx, dword ptr ds:[_RwEngineInstance]
add esp, 048h
push 1
push 6
call dword ptr [edx + 020h]
add esp, 8
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
