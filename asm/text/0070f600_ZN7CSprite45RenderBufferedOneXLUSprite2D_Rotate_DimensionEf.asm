.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern TempBufferRenderIndexList:byte
extern _ZN7CSprite14Set4Vertices2DEP12RwD3D9VertexffffffffRK5CRGBAS4_S4_S4_:near
extern _ZN7CSprite17FlushSpriteBufferEv:near
extern _ZN7CSprite31m_bFlushSpriteBufferSwitchZTestE:byte
extern radiosityVertexBuffer:byte
extern unk_c6a158:byte
public _ZN7CSprite45RenderBufferedOneXLUSprite2D_Rotate_DimensionEffffRK6RwRGBAsfh
public loc_70f75b
.text segment byte public use32 'CODE'
_ZN7CSprite45RenderBufferedOneXLUSprite2D_Rotate_DimensionEffffRK6RwRGBAsfh:
fld dword ptr [esp + 01Ch]
movsx eax, word ptr [esp + 018h]
fsin
mov ecx, dword ptr [esp + 014h]
mov dword ptr ds:[_ZN7CSprite31m_bFlushSpriteBufferSwitchZTestE], 1
movzx edx, byte ptr [ecx]
push esi
push edi
fld dword ptr [esp + 024h]
imul edx, eax
fcos
sar edx, 8
mov byte ptr [esp + 020h], dl
movzx edx, byte ptr [ecx + 1]
movzx ecx, byte ptr [ecx + 2]
imul edx, eax
fld st(1)
imul ecx, eax
fmul dword ptr [esp + 014h]
sar edx, 8
mov byte ptr [esp + 021h], dl
mov dl, byte ptr [esp + 028h]
fstp dword ptr [esp + 028h]
sar ecx, 8
fld dword ptr [esp + 018h]
lea eax, [esp + 020h]
fmul st(0), st(1)
push eax
mov byte ptr [esp + 026h], cl
lea ecx, [esp + 024h]
fstp dword ptr [esp + 020h]
push ecx
mov byte ptr [esp + 02Bh], dl
fmul dword ptr [esp + 01Ch]
lea edx, [esp + 028h]
fld dword ptr [esp + 014h]
push edx
lea eax, [esp + 02Ch]
fsub st(0), st(1)
push eax
fxch st(2)
sub esp, 020h
fmul dword ptr [esp + 048h]
fstp dword ptr [esp + 054h]
fld dword ptr [esp + 040h]
fsub dword ptr [esp + 04Ch]
fld dword ptr [esp + 04Ch]
fadd dword ptr [esp + 058h]
fadd dword ptr [esp + 040h]
fstp dword ptr [esp + 01Ch]
fld dword ptr [esp + 054h]
fadd st(0), st(3)
fstp dword ptr [esp + 018h]
fld dword ptr [esp + 058h]
fadd st(0), st(1)
fstp dword ptr [esp + 014h]
fxch st(2)
fsub dword ptr [esp + 054h]
fstp dword ptr [esp + 010h]
fld dword ptr [esp + 04Ch]
fadd dword ptr [esp + 040h]
fsub dword ptr [esp + 058h]
fstp dword ptr [esp + 0Ch]
fld dword ptr [esp + 054h]
fadd st(0), st(1)
fadd dword ptr [esp + 03Ch]
fstp dword ptr [esp + 8]
fxch st(1)
fsub dword ptr [esp + 058h]
fstp dword ptr [esp + 4]
fadd dword ptr [esp + 03Ch]
fsub dword ptr [esp + 054h]
mov esi, dword ptr ds:[unk_c6a158]
mov ecx, esi
imul ecx, ecx, 070h
add ecx, offset radiosityVertexBuffer
fstp dword ptr [esp]
push ecx
call near ptr _ZN7CSprite14Set4Vertices2DEP12RwD3D9VertexffffffffRK5CRGBAS4_S4_S4_
lea ecx, [esi*4]
lea eax, [esi + esi*2]
lea eax, [eax*4 + TempBufferRenderIndexList]
add esp, 034h
lea edx, [ecx + 1]
lea edi, [ecx + 3]
inc esi
mov word ptr [eax + 2], dx
lea edx, [ecx + 2]
mov word ptr [eax + 6], di
pop edi
mov dword ptr ds:[unk_c6a158], esi
cmp esi, 0180h
mov word ptr [eax], cx
mov word ptr [eax + 4], dx
mov word ptr [eax + 8], cx
mov word ptr [eax + 0Ah], dx
pop esi
jl short loc_70f75b
jmp near ptr _ZN7CSprite17FlushSpriteBufferEv
loc_70f75b:
ret
db 090h,090h,090h,090h
.text ends
end
