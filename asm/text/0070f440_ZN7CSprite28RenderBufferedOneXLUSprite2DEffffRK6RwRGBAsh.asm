.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern TempBufferRenderIndexList:byte
extern _ZN7CSprite14Set4Vertices2DEP14RwOpenGLVertexRK5CRectRK5CRGBAS7_S7_S7_:near
extern _ZN7CSprite17FlushSpriteBufferEv:near
extern _ZN7CSprite31m_bFlushSpriteBufferSwitchZTestE:byte
extern radiosityVertexBuffer:byte
extern unk_c6a158:byte
public _ZN7CSprite28RenderBufferedOneXLUSprite2DEffffRK6RwRGBAsh
public loc_70f536
.text segment byte public use32 'CODE'
_ZN7CSprite28RenderBufferedOneXLUSprite2DEffffRK6RwRGBAsh:
sub esp, 010h
movsx eax, word ptr [esp + 028h]
fld dword ptr [esp + 014h]
mov ecx, dword ptr [esp + 024h]
fsub dword ptr [esp + 01Ch]
mov dword ptr ds:[_ZN7CSprite31m_bFlushSpriteBufferSwitchZTestE], 1
movzx edx, byte ptr [ecx]
db 0D9h,05Ch,024h,00h ; fstp dword ptr [esp]
fld dword ptr [esp + 018h]
imul edx, eax
fsub dword ptr [esp + 020h]
fstp dword ptr [esp + 0Ch]
fld dword ptr [esp + 014h]
fadd dword ptr [esp + 01Ch]
fstp dword ptr [esp + 8]
fld dword ptr [esp + 018h]
sar edx, 8
fadd dword ptr [esp + 020h]
mov byte ptr [esp + 028h], dl
movzx edx, byte ptr [ecx + 1]
fstp dword ptr [esp + 4]
movzx ecx, byte ptr [ecx + 2]
imul edx, eax
imul ecx, eax
push esi
mov esi, dword ptr ds:[unk_c6a158]
sar edx, 8
push edi
mov byte ptr [esp + 031h], dl
mov dl, byte ptr [esp + 034h]
sar ecx, 8
mov byte ptr [esp + 032h], cl
mov byte ptr [esp + 033h], dl
lea eax, [esp + 030h]
push eax
lea ecx, [esp + 034h]
push ecx
lea edx, [esp + 038h]
push edx
mov edx, esi
imul edx, edx, 070h
lea eax, [esp + 03Ch]
push eax
lea ecx, [esp + 018h]
push ecx
add edx, offset radiosityVertexBuffer
push edx
call near ptr _ZN7CSprite14Set4Vertices2DEP14RwOpenGLVertexRK5CRectRK5CRGBAS7_S7_S7_
lea ecx, [esi*4]
lea eax, [esi + esi*2]
lea eax, [eax*4 + TempBufferRenderIndexList]
add esp, 018h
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
jl short loc_70f536
add esp, 010h
jmp near ptr _ZN7CSprite17FlushSpriteBufferEv
loc_70f536:
add esp, 010h
ret
db 090h,090h,090h,090h,090h,090h
.text ends
end
