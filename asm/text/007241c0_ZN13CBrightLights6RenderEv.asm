.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern TempBufferIndicesStored:byte
extern TempBufferRenderIndexList:byte
extern TempBufferVerticesStored:byte
extern TempVertexBuffer:byte
extern _RwEngineInstance:byte
extern _Z10LittleTestv:near
extern _Z15RwIm3DTransformP18RxObjSpace3DVertexjP11RwMatrixTagj:near
extern _Z28RwIm3DRenderIndexedPrimitive15RwPrimitiveTypePti:near
extern _Z9RwIm3DEndv:near
extern _ZN13CBrightLights15NumBrightLightsE:byte
extern _ZN13CBrightLights23RenderOutGeometryBufferEv:near
extern __ftol2:near
extern _rand:near
extern fOne:byte
extern sniperZoomValue:byte
extern unk_858b8c:byte
extern unk_858cb4:byte
extern unk_858cc4:byte
extern unk_859ab0:byte
extern unk_863e0c:byte
extern unk_8d5d8c:byte
extern unk_8d5d90:byte
extern unk_8d5d94:byte
extern unk_8d5d98:byte
extern unk_8d5d9c:byte
extern unk_8d5da0:byte
extern unk_8d5da4:byte
extern unk_8d5da8:byte
extern unk_8d5dac:byte
extern unk_8d5db0:byte
extern unk_8d5db4:byte
extern unk_8d5db8:byte
extern unk_8d5dbc:byte
extern unk_8d5dd4:byte
extern unk_8d5e48:byte
extern unk_c4b95a:byte
extern unk_c4d95c:byte
extern unk_c4d960:byte
extern unk_c4d970:byte
extern unk_c4d97c:byte
extern unk_c4d980:byte
extern unk_c4d984:byte
extern unk_c4d994:byte
extern unk_c4d9a0:byte
extern unk_c4d9a4:byte
extern unk_c4d9a8:byte
extern unk_c4d9b8:byte
extern unk_c4d9c4:byte
extern unk_c4d9c8:byte
extern unk_c4d9cc:byte
extern unk_c4d9dc:byte
extern unk_c4d9e8:byte
extern unk_c4d9ec:byte
extern unk_c4d9f0:byte
extern unk_c4da00:byte
extern unk_c4da0c:byte
extern unk_c4da10:byte
extern unk_c4da14:byte
extern unk_c4da24:byte
extern unk_c7cb64:byte
public _ZN13CBrightLights6RenderEv
public loc_724250
public loc_724260
public loc_724265
public loc_72429b
public loc_7242ad
public loc_7242c3
public loc_7242d4
public loc_7242d8
public loc_7242ec
public loc_72430c
public loc_724323
public loc_7245a0
public loc_7245cd
public loc_724600
public loc_724670
public loc_7246a0
public loc_7246ac
public loc_724709
public loc_724715
public loc_72472a
public loc_724730
public loc_724740
public loc_724750
public loc_72475c
.text segment byte public use32 'CODE'
_ZN13CBrightLights6RenderEv:
mov eax, dword ptr ds:[_ZN13CBrightLights15NumBrightLightsE]
sub esp, 0Ch
push esi
xor esi, esi
cmp eax, esi
db 0Fh,084h,057h,05h,00h,00h ; je 0x72472a
mov eax, dword ptr ds:[_RwEngineInstance]
push edi
push 1
push 0Ch
call dword ptr [eax + 020h]
mov ecx, dword ptr ds:[_RwEngineInstance]
push 1
push 8
call dword ptr [ecx + 020h]
mov edx, dword ptr ds:[_RwEngineInstance]
push 5
push 0Ah
call dword ptr [edx + 020h]
mov eax, dword ptr ds:[_RwEngineInstance]
push 6
push 0Bh
call dword ptr [eax + 020h]
mov ecx, dword ptr ds:[_RwEngineInstance]
push esi
push 1
call dword ptr [ecx + 020h]
mov edx, dword ptr ds:[_RwEngineInstance]
push 1
push 014h
call dword ptr [edx + 020h]
mov eax, dword ptr ds:[_ZN13CBrightLights15NumBrightLightsE]
xor edi, edi
xor edx, edx
add esp, 030h
cmp eax, esi
mov dword ptr ds:[TempBufferIndicesStored], edi
mov dword ptr ds:[TempBufferVerticesStored], edx
mov dword ptr [esp + 010h], esi
db 0Fh,08Eh,0D2h,04h,00h,00h ; jle 0x724715
push ebx
mov bl, byte ptr [esp + 0Fh]
push ebp
mov esi, offset unk_c7cb64
mov edi, edi
loc_724250:
cmp edi, 0FD8h
jg short loc_724260
cmp edx, 07D8h
jle short loc_724265
loc_724260:
call near ptr _ZN13CBrightLights23RenderOutGeometryBufferEv
loc_724265:
call near ptr _rand
and eax, 0FFh
mov dword ptr [esp + 014h], eax
fild dword ptr [esp + 014h]
movzx eax, byte ptr [esi + 028h]
lea edi, [eax - 1]
cmp edi, 0Eh
fmul dword ptr ds:[unk_858cc4]
fstp dword ptr [esp + 014h]
db 077h,04Bh ; ja 0x7242d8
db 0Fh,0B6h,087h ; movzx eax, byte ptr [edi + 0x724740]
dd offset loc_724740
db 0FFh,024h,085h ; jmp dword ptr [eax*4 + 0x724730]
dd offset loc_724730
loc_72429b:
fld dword ptr [esp + 014h]
or bl, 0FFh
call near ptr __ftol2
mov byte ptr [esp + 012h], al
jmp short loc_7242d4
loc_7242ad:
fld dword ptr [esp + 014h]
call near ptr __ftol2
mov bl, al
mov byte ptr [esp + 012h], 0FFh
mov byte ptr [esp + 013h], bl
jmp short loc_7242d8
loc_7242c3:
fld dword ptr [esp + 014h]
or bl, 0FFh
mov byte ptr [esp + 012h], 080h
call near ptr __ftol2
loc_7242d4:
mov byte ptr [esp + 013h], al
loc_7242d8:
fld dword ptr [esi + 024h]
fcomp dword ptr ds:[unk_858cb4]
fnstsw ax
test ah, 5
jp short loc_7242ec
or al, 0FFh
jmp short loc_72430c
loc_7242ec:
fld dword ptr [esi + 024h]
fsub dword ptr ds:[unk_858cb4]
fmul dword ptr ds:[unk_863e0c]
fsubr dword ptr ds:[fOne]
fmul dword ptr ds:[sniperZoomValue]
call near ptr __ftol2
loc_72430c:
cmp edi, 0Eh
db 0Fh,087h,08Bh,03h,00h,00h ; ja 0x7246a0
db 0Fh,0B6h,08Fh ; movzx ecx, byte ptr [edi + 0x72475c]
dd offset loc_72475c
db 0FFh,024h,08Dh ; jmp dword ptr [ecx*4 + 0x724750]
dd offset loc_724750
loc_724323:
movzx edx, al
mov dword ptr [esp + 014h], edx
fild dword ptr [esp + 014h]
fmul dword ptr ds:[unk_858b8c]
call near ptr __ftol2
fld dword ptr ds:[unk_8d5da4]
fmul dword ptr [esi]
movzx edx, byte ptr [esp + 013h]
fld dword ptr ds:[unk_8d5d8c]
xor ecx, ecx
fmul dword ptr [esi + 0Ch]
mov ch, al
movzx eax, byte ptr [esp + 012h]
faddp st(1), st(0)
fadd dword ptr [esi - 0Ch]
mov cl, bl
shl ecx, 8
or ecx, eax
shl ecx, 8
or ecx, edx
mov edx, dword ptr ds:[TempBufferVerticesStored]
lea eax, [edx + edx*8]
shl eax, 2
mov dword ptr [eax + unk_c4d970], ecx
fstp dword ptr [eax + TempVertexBuffer]
fld dword ptr ds:[unk_8d5d8c]
fmul dword ptr [esi + 010h]
fld dword ptr ds:[unk_8d5da4]
fmul dword ptr [esi + 4]
faddp st(1), st(0)
fadd dword ptr [esi - 8]
fstp dword ptr [eax + unk_c4d95c]
fld dword ptr ds:[unk_8d5da4]
fmul dword ptr [esi + 8]
fld dword ptr ds:[unk_8d5d8c]
fmul dword ptr [esi + 014h]
faddp st(1), st(0)
fadd dword ptr [esi - 4]
fstp dword ptr [eax + unk_c4d960]
mov dword ptr [eax + unk_c4d994], ecx
fld dword ptr ds:[unk_8d5da8]
fmul dword ptr [esi]
fld dword ptr ds:[unk_8d5d90]
fmul dword ptr [esi + 0Ch]
faddp st(1), st(0)
fadd dword ptr [esi - 0Ch]
fstp dword ptr [eax + unk_c4d97c]
fld dword ptr ds:[unk_8d5d90]
fmul dword ptr [esi + 010h]
fld dword ptr ds:[unk_8d5da8]
fmul dword ptr [esi + 4]
faddp st(1), st(0)
fadd dword ptr [esi - 8]
fstp dword ptr [eax + unk_c4d980]
fld dword ptr ds:[unk_8d5da8]
fmul dword ptr [esi + 8]
fld dword ptr ds:[unk_8d5d90]
fmul dword ptr [esi + 014h]
faddp st(1), st(0)
fadd dword ptr [esi - 4]
fstp dword ptr [eax + unk_c4d984]
mov dword ptr [eax + unk_c4d9b8], ecx
fld dword ptr ds:[unk_8d5d94]
fmul dword ptr [esi + 0Ch]
fld dword ptr ds:[unk_8d5dac]
fmul dword ptr [esi]
faddp st(1), st(0)
fadd dword ptr [esi - 0Ch]
fstp dword ptr [eax + unk_c4d9a0]
fld dword ptr ds:[unk_8d5dac]
fmul dword ptr [esi + 4]
fld dword ptr ds:[unk_8d5d94]
fmul dword ptr [esi + 010h]
faddp st(1), st(0)
fadd dword ptr [esi - 8]
fstp dword ptr [eax + unk_c4d9a4]
fld dword ptr ds:[unk_8d5d94]
fmul dword ptr [esi + 014h]
fld dword ptr ds:[unk_8d5dac]
fmul dword ptr [esi + 8]
faddp st(1), st(0)
fadd dword ptr [esi - 4]
mov edi, dword ptr ds:[TempBufferIndicesStored]
fstp dword ptr [eax + unk_c4d9a8]
mov dword ptr [eax + unk_c4d9dc], ecx
fld dword ptr ds:[unk_8d5d98]
fmul dword ptr [esi + 0Ch]
fld dword ptr ds:[unk_8d5db0]
fmul dword ptr [esi]
faddp st(1), st(0)
fadd dword ptr [esi - 0Ch]
fstp dword ptr [eax + unk_c4d9c4]
fld dword ptr ds:[unk_8d5db0]
fmul dword ptr [esi + 4]
fld dword ptr ds:[unk_8d5d98]
fmul dword ptr [esi + 010h]
faddp st(1), st(0)
fadd dword ptr [esi - 8]
fstp dword ptr [eax + unk_c4d9c8]
fld dword ptr ds:[unk_8d5d98]
fmul dword ptr [esi + 014h]
fld dword ptr ds:[unk_8d5db0]
fmul dword ptr [esi + 8]
faddp st(1), st(0)
fadd dword ptr [esi - 4]
fstp dword ptr [eax + unk_c4d9cc]
mov dword ptr [eax + unk_c4da00], ecx
fld dword ptr ds:[unk_8d5d9c]
fmul dword ptr [esi + 0Ch]
fld dword ptr ds:[unk_8d5db4]
fmul dword ptr [esi]
faddp st(1), st(0)
fadd dword ptr [esi - 0Ch]
fstp dword ptr [eax + unk_c4d9e8]
fld dword ptr ds:[unk_8d5db4]
fmul dword ptr [esi + 4]
fld dword ptr ds:[unk_8d5d9c]
fmul dword ptr [esi + 010h]
faddp st(1), st(0)
fadd dword ptr [esi - 8]
fstp dword ptr [eax + unk_c4d9ec]
fld dword ptr ds:[unk_8d5d9c]
fmul dword ptr [esi + 014h]
fld dword ptr ds:[unk_8d5db4]
fmul dword ptr [esi + 8]
faddp st(1), st(0)
fadd dword ptr [esi - 4]
fstp dword ptr [eax + unk_c4d9f0]
mov dword ptr [eax + unk_c4da24], ecx
fld dword ptr ds:[unk_8d5da0]
lea ecx, [edi*2 + TempBufferRenderIndexList]
fmul dword ptr [esi + 0Ch]
fld dword ptr ds:[unk_8d5db8]
fmul dword ptr [esi]
faddp st(1), st(0)
fadd dword ptr [esi - 0Ch]
fstp dword ptr [eax + unk_c4da0c]
fld dword ptr ds:[unk_8d5db8]
fmul dword ptr [esi + 4]
fld dword ptr ds:[unk_8d5da0]
fmul dword ptr [esi + 010h]
faddp st(1), st(0)
fadd dword ptr [esi - 8]
fstp dword ptr [eax + unk_c4da10]
fld dword ptr ds:[unk_8d5da0]
fmul dword ptr [esi + 014h]
fld dword ptr ds:[unk_8d5db8]
fmul dword ptr [esi + 8]
faddp st(1), st(0)
fadd dword ptr [esi - 4]
fstp dword ptr [eax + unk_c4da14]
mov eax, offset unk_8d5dbc
db 08Dh,0A4h,024h,00h,00h,00h,00h ; lea esp, [esp]
loc_7245a0:
mov bp, word ptr [eax]
add bp, dx
mov word ptr [ecx], bp
add eax, 2
add ecx, 2
cmp eax, offset unk_8d5dd4
jl short loc_7245a0
add edi, 0Ch
add edx, 6
mov dword ptr ds:[TempBufferIndicesStored], edi
mov dword ptr ds:[TempBufferVerticesStored], edx
jmp near ptr loc_7246ac
loc_7245cd:
xor edx, edx
mov dh, al
movzx eax, byte ptr [esp + 012h]
xor ecx, ecx
mov dword ptr [esp + 014h], ecx
mov dl, bl
shl edx, 8
or edx, eax
movzx eax, byte ptr [esp + 013h]
shl edx, 8
mov edi, edx
mov edx, dword ptr ds:[TempBufferVerticesStored]
or edi, eax
lea eax, [edx + edx*8]
lea eax, [eax*4 + TempVertexBuffer]
nop
loc_724600:
fild dword ptr [esp + 014h]
mov dword ptr [eax + 018h], edi
inc ecx
add eax, 024h
cmp ecx, 8
fmul dword ptr ds:[unk_859ab0]
mov dword ptr [esp + 014h], ecx
fld st(0)
fsin
fmul dword ptr ds:[unk_8d5e48]
fxch st(1)
fcos
fmul dword ptr ds:[unk_8d5e48]
fld st(0)
fmul dword ptr [esi]
fld st(2)
fmul dword ptr [esi + 0Ch]
faddp st(1), st(0)
fadd dword ptr [esi - 0Ch]
fstp dword ptr [eax - 024h]
fld st(0)
fmul dword ptr [esi + 4]
fld st(2)
fmul dword ptr [esi + 010h]
faddp st(1), st(0)
fadd dword ptr [esi - 8]
fstp dword ptr [eax - 020h]
fmul dword ptr [esi + 8]
fxch st(1)
fmul dword ptr [esi + 014h]
faddp st(1), st(0)
fadd dword ptr [esi - 4]
fstp dword ptr [eax - 01Ch]
jl short loc_724600
mov edi, dword ptr ds:[TempBufferIndicesStored]
xor eax, eax
lea ecx, [edi*2 + unk_c4b95a]
loc_724670:
lea ebp, [eax + edx*1 + 1]
mov word ptr [ecx - 2], dx
mov word ptr [ecx], bp
lea ebp, [eax + edx*1 + 2]
mov word ptr [ecx + 2], bp
inc eax
add ecx, 6
cmp eax, 6
jl short loc_724670
add edi, 012h
add edx, 8
mov dword ptr ds:[TempBufferIndicesStored], edi
mov dword ptr ds:[TempBufferVerticesStored], edx
jmp short loc_7246ac
loc_7246a0:
mov edi, dword ptr ds:[TempBufferIndicesStored]
mov edx, dword ptr ds:[TempBufferVerticesStored]
loc_7246ac:
mov eax, dword ptr [esp + 018h]
mov ecx, dword ptr ds:[_ZN13CBrightLights15NumBrightLightsE]
inc eax
add esi, 038h
cmp eax, ecx
mov dword ptr [esp + 018h], eax
db 0Fh,08Ch,08Ah,0FBh,0FFh,0FFh ; jl 0x724250
xor esi, esi
cmp edi, esi
pop ebp
pop ebx
je short loc_724715
call near ptr _Z10LittleTestv
mov ecx, dword ptr ds:[TempBufferVerticesStored]
push 1
push esi
push ecx
push offset TempVertexBuffer
call near ptr _Z15RwIm3DTransformP18RxObjSpace3DVertexjP11RwMatrixTagj
add esp, 010h
test eax, eax
je short loc_724709
mov edx, dword ptr ds:[TempBufferIndicesStored]
push edx
push offset TempBufferRenderIndexList
push 3
call near ptr _Z28RwIm3DRenderIndexedPrimitive15RwPrimitiveTypePti
add esp, 0Ch
call near ptr _Z9RwIm3DEndv
loc_724709:
mov dword ptr ds:[TempBufferVerticesStored], esi
mov dword ptr ds:[TempBufferIndicesStored], esi
loc_724715:
mov eax, dword ptr ds:[_RwEngineInstance]
push esi
push 0Ch
call dword ptr [eax + 020h]
add esp, 8
mov dword ptr ds:[_ZN13CBrightLights15NumBrightLightsE], esi
pop edi
loc_72472a:
pop esi
add esp, 0Ch
ret
nop
loc_724730:
dd offset loc_7242ad
dd offset loc_7242c3
dd offset loc_72429b
dd offset loc_7242d8
loc_724740:
db 00h,01h,02h,03h,03h,03h,03h,03h,03h,03h,03h,03h,00h,01h,02h,090h
loc_724750:
dd offset loc_724323
dd offset loc_7245cd
dd offset loc_7246a0
loc_72475c:
db 00h,00h,00h,02h,02h,02h,02h,02h,02h,02h,02h,02h,01h,01h,01h,090h
db 090h,090h,090h,090h
.text ends
end
