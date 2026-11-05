.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _RwEngineInstance:byte
extern _ZN7CSprite14Set4Vertices2DEP14RwOpenGLVertexRK5CRectRK5CRGBAS7_S7_S7_:near
extern _im2DRenderPrimitive:near
extern vertices:byte
public _ZN7CSprite20RenderOneXLUSprite2DEffffRK6RwRGBAsh
.text segment byte public use32 'CODE'
_ZN7CSprite20RenderOneXLUSprite2DEffffRK6RwRGBAsh:
sub esp, 010h
movsx eax, word ptr [esp + 028h]
fld dword ptr [esp + 014h]
mov ecx, dword ptr [esp + 024h]
fsub dword ptr [esp + 01Ch]
movzx edx, byte ptr [ecx]
db 0D9h,05Ch,024h,00h ; fstp dword ptr [esp]
imul edx, eax
fld dword ptr [esp + 018h]
fsub dword ptr [esp + 020h]
fstp dword ptr [esp + 0Ch]
fld dword ptr [esp + 014h]
fadd dword ptr [esp + 01Ch]
fstp dword ptr [esp + 8]
sar edx, 8
fld dword ptr [esp + 018h]
mov byte ptr [esp + 028h], dl
fadd dword ptr [esp + 020h]
movzx edx, byte ptr [ecx + 1]
fstp dword ptr [esp + 4]
movzx ecx, byte ptr [ecx + 2]
imul edx, eax
imul ecx, eax
sar edx, 8
sar ecx, 8
mov byte ptr [esp + 029h], dl
mov dl, byte ptr [esp + 02Ch]
mov byte ptr [esp + 02Ah], cl
lea eax, [esp + 028h]
push eax
lea ecx, [esp + 02Ch]
push ecx
mov byte ptr [esp + 033h], dl
lea edx, [esp + 030h]
push edx
lea eax, [esp + 034h]
push eax
lea ecx, [esp + 010h]
push ecx
push offset vertices
call near ptr _ZN7CSprite14Set4Vertices2DEP14RwOpenGLVertexRK5CRectRK5CRGBAS7_S7_S7_
mov edx, dword ptr ds:[_RwEngineInstance]
push 0
push 6
call dword ptr [edx + 020h]
push 4
push offset vertices
push 5
call near ptr _im2DRenderPrimitive
mov eax, dword ptr ds:[_RwEngineInstance]
push 1
push 6
call dword ptr [eax + 020h]
add esp, 044h
ret
db 090h,090h,090h,090h,090h
.text ends
end
