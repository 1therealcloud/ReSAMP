.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern Camera:byte
extern TempBufferIndicesStored:byte
extern TempBufferVerticesStored:byte
extern _RwEngineInstance:byte
extern _Z17RwCameraEndUpdateP8RwCamera:near
extern _Z19RsCameraBeginUpdateP8RwCamera:near
extern _ZN12CPostEffects18pRasterFrontBufferE:byte
extern _ZN12CPostEffects28ImmediateModeRenderStatesSetEv:near
extern _ZN12CPostEffects30ImmediateModeRenderStatesStoreEv:near
extern _ZN12CPostEffects32ImmediateModeRenderStatesReStoreEv:near
extern _ZN6CTimer22m_snTimeInMillisecondsE:byte
extern __ftol2:near
extern _im2DRenderPrimitive:near
extern fOne:byte
extern radiosityVertexBuffer:byte
extern unk_858c54:byte
extern unk_c5f95c:byte
extern unk_c5f960:byte
extern unk_c5f964:byte
extern unk_c5f968:byte
extern unk_c5f96c:byte
extern unk_c5f970:byte
extern unk_c5f974:byte
extern unk_c5f978:byte
extern unk_c5f97c:byte
extern unk_c5f980:byte
extern unk_c5f984:byte
extern unk_c5f988:byte
extern unk_c5f98c:byte
public _ZN12CPostEffects16UnderWaterRippleE6RwRGBAffiff
public loc_703a56
public loc_703a80
public loc_703b81
public loc_703b87
public loc_703ba0
public loc_703c9e
.text segment byte public use32 'CODE'
_ZN12CPostEffects16UnderWaterRippleE6RwRGBAffiff:
sub esp, 014h
mov eax, dword ptr [esp + 018h]
push ebx
push ebp
push esi
push edi
movzx ebx, ah
movzx edi, al
mov eax, dword ptr ds:[Camera]
push eax
mov dword ptr [esp + 020h], ebx
call near ptr _Z17RwCameraEndUpdateP8RwCamera
mov ecx, dword ptr ds:[Camera]
push ecx
call near ptr _Z19RsCameraBeginUpdateP8RwCamera
xor ebp, ebp
mov dword ptr ds:[TempBufferVerticesStored], ebp
mov dword ptr ds:[TempBufferIndicesStored], ebp
call near ptr _ZN12CPostEffects30ImmediateModeRenderStatesStoreEv
call near ptr _ZN12CPostEffects28ImmediateModeRenderStatesSetEv
mov edx, dword ptr ds:[_ZN12CPostEffects18pRasterFrontBufferE]
mov eax, dword ptr ds:[_RwEngineInstance]
push edx
push 1
call dword ptr [eax + 020h]
fld dword ptr [esp + 03Ch]
db 0DCh,0C0h ; fadd st(0), st(0)
add esp, 010h
call near ptr __ftol2
mov esi, dword ptr ds:[_ZN12CPostEffects18pRasterFrontBufferE]
mov dword ptr [esp + 018h], eax
mov eax, dword ptr [esi + 010h]
cmp eax, ebp
mov dword ptr [esp + 010h], ebp
mov dword ptr [esp + 014h], eax
jle near ptr loc_703b81
mov ecx, dword ptr ds:[_ZN6CTimer22m_snTimeInMillisecondsE]
fild dword ptr ds:[_ZN6CTimer22m_snTimeInMillisecondsE]
test ecx, ecx
jge short loc_703a56
fadd dword ptr ds:[unk_858c54]
loc_703a56:
movzx eax, byte ptr [esp + 02Ah]
fmul dword ptr [esp + 038h]
mov ebp, edi
or ebp, 0FFFFFF00h
shl ebp, 8
or ebp, ebx
mov ebx, dword ptr ds:[TempBufferVerticesStored]
shl ebp, 8
or ebp, eax
jmp short loc_703a80
db 08Dh,0A4h,024h,00h,00h,00h,00h ; lea esp, [esp]
loc_703a80:
fild dword ptr [esp + 010h]
mov edx, dword ptr ds:[_RwEngineInstance]
fld dword ptr [esp + 03Ch]
mov eax, ebx
imul eax, eax, 01Ch
fmul st(0), st(1)
fadd st(0), st(2)
add ebx, 2
fsin
fmul dword ptr [esp + 02Ch]
fild dword ptr [esp + 014h]
fdivr st(0), st(2)
fld st(1)
fadd dword ptr [esp + 02Ch]
fidiv dword ptr [esi + 0Ch]
fstp dword ptr [eax + unk_c5f96c]
fst dword ptr [eax + unk_c5f970]
mov dword ptr [eax + radiosityVertexBuffer], 0
fld st(2)
fstp dword ptr [eax + unk_c5f95c]
mov ecx, dword ptr [edx + 018h]
mov edx, dword ptr ds:[Camera]
fld dword ptr ds:[fOne]
mov dword ptr [eax + unk_c5f960], ecx
fdiv dword ptr [edx + 080h]
mov edx, dword ptr [esp + 018h]
fstp dword ptr [eax + unk_c5f964]
fild dword ptr [esi + 0Ch]
fld st(0)
fadd st(0), st(3)
fsub dword ptr [esp + 02Ch]
fdiv st(0), st(1)
fstp dword ptr [eax + unk_c5f988]
fstp st(0)
fstp dword ptr [eax + unk_c5f98c]
mov ecx, dword ptr [esi + 0Ch]
add ecx, edx
mov edx, dword ptr ds:[_RwEngineInstance]
fstp st(0)
mov dword ptr [esp + 014h], ecx
fild dword ptr [esp + 014h]
fstp dword ptr [eax + unk_c5f974]
fst dword ptr [eax + unk_c5f978]
mov ecx, dword ptr [edx + 018h]
mov edx, dword ptr ds:[Camera]
fld dword ptr ds:[fOne]
mov dword ptr [eax + unk_c5f97c], ecx
fdiv dword ptr [edx + 080h]
mov dword ptr ds:[TempBufferVerticesStored], ebx
fstp dword ptr [eax + unk_c5f980]
mov dword ptr [eax + unk_c5f968], ebp
mov dword ptr [eax + unk_c5f984], ebp
fadd dword ptr [esp + 030h]
call near ptr __ftol2
mov ecx, dword ptr [esi + 010h]
cmp eax, ecx
mov dword ptr [esp + 010h], eax
mov dword ptr [esp + 014h], ecx
jl near ptr loc_703a80
fstp st(0)
jmp short loc_703b87
loc_703b81:
mov ebx, dword ptr ds:[TempBufferVerticesStored]
loc_703b87:
mov eax, dword ptr ds:[_ZN6CTimer22m_snTimeInMillisecondsE]
fild dword ptr [esp + 010h]
test eax, eax
fild dword ptr ds:[_ZN6CTimer22m_snTimeInMillisecondsE]
jge short loc_703ba0
fadd dword ptr ds:[unk_858c54]
loc_703ba0:
fmul dword ptr [esp + 038h]
mov edx, dword ptr ds:[_RwEngineInstance]
fld st(1)
mov eax, ebx
fmul dword ptr [esp + 03Ch]
imul eax, eax, 01Ch
faddp st(1), st(0)
mov ebp, dword ptr [esp + 018h]
fsin
or edi, 0FFFFFF00h
shl edi, 8
add ebx, 2
fild dword ptr [esi + 010h]
fdivr st(0), st(2)
fld st(1)
fadd dword ptr [esp + 02Ch]
fidiv dword ptr [esi + 0Ch]
fstp dword ptr [eax + unk_c5f96c]
fst dword ptr [eax + unk_c5f970]
mov dword ptr [eax + radiosityVertexBuffer], 0
fld st(2)
fstp dword ptr [eax + unk_c5f95c]
mov ecx, dword ptr [edx + 018h]
fld dword ptr ds:[fOne]
mov dword ptr [eax + unk_c5f960], ecx
mov ecx, dword ptr ds:[Camera]
fdiv dword ptr [ecx + 080h]
fstp dword ptr [eax + unk_c5f964]
fild dword ptr [esi + 0Ch]
fld st(0)
fadd st(0), st(3)
fsub dword ptr [esp + 02Ch]
fdiv st(0), st(1)
fstp dword ptr [eax + unk_c5f988]
fstp st(0)
fstp dword ptr [eax + unk_c5f98c]
mov esi, dword ptr [esi + 0Ch]
add esi, ebp
fstp st(0)
mov dword ptr [esp + 02Ch], esi
fild dword ptr [esp + 02Ch]
mov ebp, dword ptr [esp + 01Ch]
or edi, ebp
shl edi, 8
fstp dword ptr [eax + unk_c5f974]
fstp dword ptr [eax + unk_c5f978]
mov edx, dword ptr [edx + 018h]
fld dword ptr ds:[fOne]
mov dword ptr [eax + unk_c5f97c], edx
fdiv dword ptr [ecx + 080h]
movzx ecx, byte ptr [esp + 02Ah]
or edi, ecx
cmp ebx, 2
mov dword ptr ds:[TempBufferVerticesStored], ebx
fstp dword ptr [eax + unk_c5f980]
mov dword ptr [eax + unk_c5f968], edi
mov dword ptr [eax + unk_c5f984], edi
jle short loc_703c9e
push ebx
push offset radiosityVertexBuffer
push 4
call near ptr _im2DRenderPrimitive
add esp, 0Ch
loc_703c9e:
pop edi
pop esi
pop ebp
pop ebx
add esp, 014h
jmp near ptr _ZN12CPostEffects32ImmediateModeRenderStatesReStoreEv
db 090h,090h,090h,090h,090h,090h
.text ends
end
