.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern CVector__Magnitude:near
extern TempBufferIndicesStored:byte
extern TempBufferRenderIndexList:byte
extern TempBufferVerticesStored:byte
extern TempVertexBuffer:byte
extern _RwEngineInstance:byte
extern _Z15RwIm3DTransformP18RxObjSpace3DVertexjP11RwMatrixTagj:near
extern _Z28RwIm3DRenderIndexedPrimitive15RwPrimitiveTypePti:near
extern _Z9RwIm3DEndv:near
extern _ZN10CCullZones12PlayerNoRainEv:near
extern _ZN10CCullZones9CamNoRainEv:near
extern _ZN5CGame8currAreaE:byte
extern _ZN6CTimer11m_CodePauseE:byte
extern _ZN8CWeather14UnderWaternessE:byte
extern _ZN8CWeather4RainE:byte
extern _ZN8CWeather4WindE:byte
extern _ZN8CWeather7WindDirE:byte
extern _Znaj:near
extern __ftol2:near
extern _rand:near
extern fZero:byte
extern random:near
extern unk_858978:byte
extern unk_858b1c:byte
extern unk_858b44:byte
extern unk_858ba8:byte
extern unk_858c58:byte
extern unk_858c7c:byte
extern unk_858c80:byte
extern unk_858cc4:byte
extern unk_858cc8:byte
extern unk_858ee8:byte
extern unk_858fa0:byte
extern unk_859000:byte
extern unk_859a44:byte
extern unk_85a7d4:byte
extern unk_85b324:byte
extern unk_b6f02c:byte
extern unk_b6f03c:byte
extern unk_b6f9ac:byte
extern unk_b6f9b0:byte
extern unk_b6f9b4:byte
extern unk_b79e48:byte
extern unk_c4b95a:byte
extern unk_c4d95c:byte
extern unk_c4d960:byte
extern unk_c4d970:byte
extern unk_c4d97c:byte
extern unk_c4d980:byte
extern unk_c4d984:byte
extern unk_c4d994:byte
extern unk_c812b0:byte
extern unk_c81414:byte
extern unk_c81418:byte
extern unk_c8141c:byte
extern unk_c81420:byte
extern windVelocY:byte
extern windVelocZ:byte
public _ZN8CWeather17RenderRainStreaksEv
public loc_72afbd
public loc_72afc0
public loc_72b028
public loc_72b0b2
public loc_72b0c0
public loc_72b0fb
public loc_72b105
public loc_72b110
public loc_72b11c
public loc_72b137
public loc_72b153
public loc_72b198
public loc_72b19a
public loc_72b1a6
public loc_72b1f4
public loc_72b243
public loc_72b29d
public loc_72b2f3
public loc_72b355
public loc_72b510
public loc_72b515
public loc_72b5ca
public loc_72b617
public loc_72b623
public loc_72b625
.text segment byte public use32 'CODE'
_ZN8CWeather17RenderRainStreaksEv:
mov al, byte ptr ds:[_ZN6CTimer11m_CodePauseE]
sub esp, 02Ch
test al, al
jne near ptr loc_72b625
fild dword ptr ds:[unk_b79e48]
fsubr dword ptr ds:[unk_859a44]
fld dword ptr ds:[_ZN8CWeather4RainE]
fmul dword ptr ds:[unk_858ba8]
call near ptr __ftol2
mov dword ptr [esp + 8], eax
fimul dword ptr [esp + 8]
fmul dword ptr ds:[unk_85a7d4]
call near ptr __ftol2
mov ecx, dword ptr ds:[unk_c812b0]
cmp ecx, eax
jge short loc_72afbd
inc ecx
cmp ecx, eax
loc_72afbd:
jle short loc_72afc0
dec ecx
loc_72afc0:
push esi
xor eax, eax
xor esi, esi
cmp ecx, esi
setl al
push edi
dec eax
and eax, ecx
mov dword ptr ds:[unk_c812b0], eax
je near ptr loc_72b623
call near ptr _ZN10CCullZones9CamNoRainEv
test al, al
jne near ptr loc_72b623
call near ptr _ZN10CCullZones12PlayerNoRainEv
test al, al
jne near ptr loc_72b623
fld dword ptr ds:[_ZN8CWeather14UnderWaternessE]
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 041h
je near ptr loc_72b623
cmp dword ptr ds:[_ZN5CGame8currAreaE], esi
jne near ptr loc_72b623
mov edi, dword ptr ds:[unk_b6f03c]
cmp edi, esi
lea eax, [edi + 030h]
jne short loc_72b028
mov eax, offset unk_b6f02c
loc_72b028:
fld dword ptr [eax + 8]
fcomp dword ptr ds:[unk_858978]
fnstsw ax
test ah, 041h
je near ptr loc_72b623
cmp dword ptr ds:[unk_c81420], esi
push ebx
push ebp
mov dword ptr ds:[TempBufferIndicesStored], esi
mov dword ptr ds:[TempBufferVerticesStored], esi
jne near ptr loc_72b0fb
push 080h
call near ptr _Znaj
push 080h
mov dword ptr ds:[unk_c8141c], eax
call near ptr _Znaj
push 080h
mov dword ptr ds:[unk_c81420], eax
call near ptr _Znaj
push 020h
mov dword ptr ds:[unk_c81418], eax
call near ptr _Znaj
mov esi, dword ptr ds:[unk_c81420]
mov ebx, dword ptr ds:[unk_c8141c]
mov ebp, eax
mov eax, dword ptr ds:[unk_c81418]
add esp, 010h
xor edi, edi
sub ebx, esi
sub eax, esi
mov dword ptr ds:[unk_c81414], ebp
mov dword ptr [esp + 018h], eax
jmp short loc_72b0c0
loc_72b0b2:
mov eax, dword ptr [esp + 018h]
jmp short loc_72b0c0
db 08Dh,0A4h,024h,00h,00h,00h,00h ; lea esp, [esp]
nop
loc_72b0c0:
mov dword ptr [ebx + esi*1], 0
mov dword ptr [esi], 0
mov dword ptr [eax + esi*1], 0
fild dword ptr ds:[unk_c812b0]
fmul dword ptr ds:[unk_858cc8]
call near ptr __ftol2
mov byte ptr [edi + ebp*1], al
inc edi
add esi, 4
cmp edi, 020h
jl short loc_72b0b2
mov edi, dword ptr ds:[unk_b6f03c]
xor ebx, ebx
jmp short loc_72b110
loc_72b0fb:
mov ebp, dword ptr ds:[unk_c81414]
xor ebx, ebx
jmp short loc_72b110
loc_72b105:
mov edi, dword ptr ds:[unk_b6f03c]
jmp short loc_72b110
db 08Dh,049h,00h ; lea ecx, [ecx]
loc_72b110:
test edi, edi
lea eax, [edi + 030h]
jne short loc_72b11c
mov eax, offset unk_b6f02c
loc_72b11c:
test edi, edi
mov ecx, dword ptr ds:[unk_c81420]
fild dword ptr [ecx + ebx*4]
fsub dword ptr [eax]
lea eax, [edi + 030h]
fstp dword ptr [esp + 030h]
jne short loc_72b137
mov eax, offset unk_b6f02c
loc_72b137:
test edi, edi
mov edx, dword ptr ds:[unk_c8141c]
fild dword ptr [edx + ebx*4]
fsub dword ptr [eax + 4]
lea eax, [edi + 030h]
fstp dword ptr [esp + 034h]
jne short loc_72b153
mov eax, offset unk_b6f02c
loc_72b153:
mov ecx, dword ptr ds:[unk_c81418]
fild dword ptr [ecx + ebx*4]
lea esi, [ecx + ebx*4]
fld st(0)
fsub dword ptr [eax + 8]
mov al, byte ptr [ebx + ebp*1]
test al, al
fstp dword ptr [esp + 038h]
jbe short loc_72b198
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 041h
jnp short loc_72b19a
lea ecx, [esp + 030h]
call near ptr CVector__Magnitude
fcomp dword ptr ds:[unk_859000]
fnstsw ax
test ah, 041h
jne near ptr loc_72b29d
jmp short loc_72b19a
loc_72b198:
fstp st(0)
loc_72b19a:
test edi, edi
lea esi, [edi + 030h]
jne short loc_72b1a6
mov esi, offset unk_b6f02c
loc_72b1a6:
call near ptr _rand
mov dword ptr [esp + 018h], eax
fild dword ptr [esp + 018h]
fmul dword ptr ds:[unk_858c7c]
fmul dword ptr ds:[unk_858c80]
fld dword ptr ds:[unk_b6f9ac]
fmul dword ptr ds:[unk_858b44]
faddp st(1), st(0)
fadd dword ptr [esi]
fsub dword ptr ds:[unk_858fa0]
call near ptr __ftol2
mov edx, dword ptr ds:[unk_c81420]
mov dword ptr [edx + ebx*4], eax
mov eax, dword ptr ds:[unk_b6f03c]
test eax, eax
lea esi, [eax + 030h]
jne short loc_72b1f4
mov esi, offset unk_b6f02c
loc_72b1f4:
call near ptr _rand
mov dword ptr [esp + 018h], eax
fild dword ptr [esp + 018h]
fmul dword ptr ds:[unk_858c7c]
fmul dword ptr ds:[unk_858c80]
fld dword ptr ds:[unk_b6f9b0]
fmul dword ptr ds:[unk_858b44]
faddp st(1), st(0)
fadd dword ptr [esi + 4]
fsub dword ptr ds:[unk_858fa0]
call near ptr __ftol2
mov ecx, dword ptr ds:[unk_c8141c]
mov dword ptr [ecx + ebx*4], eax
mov eax, dword ptr ds:[unk_b6f03c]
test eax, eax
lea edi, [eax + 030h]
jne short loc_72b243
mov edi, offset unk_b6f02c
loc_72b243:
call near ptr _rand
mov edx, dword ptr ds:[unk_c81418]
mov dword ptr [esp + 018h], eax
fild dword ptr [esp + 018h]
lea esi, [edx + ebx*4]
fmul dword ptr ds:[unk_858c7c]
fmul dword ptr ds:[unk_858c80]
fld dword ptr ds:[unk_b6f9b4]
fmul dword ptr ds:[unk_858b44]
faddp st(1), st(0)
fadd dword ptr [edi + 8]
fsub dword ptr ds:[unk_858fa0]
call near ptr __ftol2
mov dword ptr [esi], eax
fild dword ptr ds:[unk_c812b0]
fmul dword ptr ds:[unk_858cc8]
call near ptr __ftol2
mov ecx, dword ptr ds:[unk_c81414]
mov byte ptr [ecx + ebx*1], al
loc_72b29d:
test bl, 1
je short loc_72b2f3
mov edx, dword ptr ds:[unk_c81420]
fild dword ptr [edx + ebx*4]
mov eax, dword ptr ds:[unk_c8141c]
fld dword ptr ds:[_ZN8CWeather7WindDirE]
fmul dword ptr ds:[_ZN8CWeather4WindE]
fmul dword ptr ds:[unk_858b1c]
fsubp st(1), st(0)
fstp dword ptr [esp + 010h]
fild dword ptr [eax + ebx*4]
fld dword ptr ds:[windVelocY]
fmul dword ptr ds:[_ZN8CWeather4WindE]
fmul dword ptr ds:[unk_858b1c]
fsubp st(1), st(0)
fstp dword ptr [esp + 014h]
fild dword ptr [esi]
fld dword ptr ds:[windVelocZ]
fmul dword ptr ds:[_ZN8CWeather4WindE]
jmp short loc_72b355
loc_72b2f3:
mov ecx, dword ptr ds:[unk_c81420]
fild dword ptr [ecx + ebx*4]
mov edx, dword ptr ds:[unk_c8141c]
fld dword ptr ds:[_ZN8CWeather7WindDirE]
fmul dword ptr ds:[_ZN8CWeather4WindE]
fmul dword ptr ds:[_ZN8CWeather4RainE]
fmul dword ptr ds:[unk_858b1c]
fsubp st(1), st(0)
fstp dword ptr [esp + 010h]
fild dword ptr [edx + ebx*4]
fld dword ptr ds:[windVelocY]
fmul dword ptr ds:[_ZN8CWeather4WindE]
fmul dword ptr ds:[_ZN8CWeather4RainE]
fmul dword ptr ds:[unk_858b1c]
fsubp st(1), st(0)
fstp dword ptr [esp + 014h]
fild dword ptr [esi]
fld dword ptr ds:[windVelocZ]
fmul dword ptr ds:[_ZN8CWeather4WindE]
fmul dword ptr ds:[_ZN8CWeather4RainE]
loc_72b355:
fmul dword ptr ds:[unk_858b1c]
fsubp st(1), st(0)
fstp dword ptr [esp + 018h]
call near ptr _rand
mov ecx, dword ptr ds:[TempBufferVerticesStored]
mov dword ptr [esp + 01Ch], eax
fild dword ptr [esp + 01Ch]
mov eax, dword ptr ds:[TempBufferIndicesStored]
mov word ptr [eax*2 + TempBufferRenderIndexList], cx
inc ecx
fmul dword ptr ds:[unk_858c7c]
mov word ptr [eax*2 + unk_c4b95a], cx
fstp dword ptr [esp + 020h]
call near ptr _rand
mov dword ptr [esp + 01Ch], eax
fild dword ptr [esp + 01Ch]
fmul dword ptr ds:[unk_858c7c]
fmul dword ptr ds:[unk_858ee8]
fsub dword ptr ds:[unk_858cc4]
fstp dword ptr [esp + 024h]
call near ptr _rand
mov dword ptr [esp + 01Ch], eax
fild dword ptr [esp + 01Ch]
fmul dword ptr ds:[unk_858c7c]
fmul dword ptr ds:[unk_858ee8]
fsub dword ptr ds:[unk_858cc4]
fstp dword ptr [esp + 028h]
call near ptr _rand
mov edx, dword ptr ds:[unk_c81414]
movzx esi, byte ptr [edx + ebx*1]
mov ecx, dword ptr ds:[TempBufferVerticesStored]
mov dword ptr [esp + 01Ch], eax
shl esi, 018h
lea eax, [ecx + ecx*8]
fild dword ptr [esp + 01Ch]
shl eax, 2
or esi, 0D2D2E6h
mov dword ptr [eax + unk_c4d970], esi
fmul dword ptr ds:[unk_858c7c]
mov esi, dword ptr ds:[unk_c81420]
fmul dword ptr ds:[unk_858cc4]
fsub dword ptr ds:[unk_858b1c]
fild dword ptr [esi + ebx*4]
mov esi, dword ptr ds:[unk_c8141c]
fadd dword ptr [esp + 024h]
fstp dword ptr [eax + TempVertexBuffer]
fild dword ptr [esi + ebx*4]
mov esi, dword ptr ds:[unk_c81418]
fadd dword ptr [esp + 028h]
fstp dword ptr [eax + unk_c4d95c]
fild dword ptr [esi + ebx*4]
fadd st(0), st(1)
fstp dword ptr [eax + unk_c4d960]
movzx edx, byte ptr [edx + ebx*1]
fld dword ptr [esp + 024h]
shl edx, 017h
fadd dword ptr [esp + 010h]
or edx, 0D2D2E6h
mov dword ptr [eax + unk_c4d994], edx
add ecx, 2
fstp dword ptr [eax + unk_c4d97c]
mov dword ptr ds:[TempBufferVerticesStored], ecx
fld dword ptr [esp + 028h]
mov ecx, dword ptr ds:[TempBufferIndicesStored]
fadd dword ptr [esp + 014h]
fstp dword ptr [eax + unk_c4d980]
fld dword ptr [esp + 020h]
fmul dword ptr ds:[unk_858ee8]
fadd dword ptr ds:[unk_858b1c]
fadd st(0), st(1)
fadd dword ptr [esp + 018h]
fstp dword ptr [eax + unk_c4d984]
fstp st(0)
add ecx, 2
mov dword ptr ds:[TempBufferIndicesStored], ecx
call near ptr _rand
mov esi, dword ptr ds:[unk_c81418]
mov dword ptr [esp + 020h], eax
fild dword ptr [esp + 020h]
fmul dword ptr ds:[unk_858c7c]
fild dword ptr [esi + ebx*4]
fxch st(1)
fmul dword ptr ds:[unk_85b324]
fadd dword ptr ds:[unk_858c58]
fsubp st(1), st(0)
call near ptr __ftol2
push 5
push 2
mov dword ptr [esi + ebx*4], eax
call near ptr random
mov ebp, dword ptr ds:[unk_c81414]
mov cl, byte ptr [ebx + ebp*1]
movzx edx, cl
add esp, 8
cmp edx, eax
jg short loc_72b510
mov byte ptr [ebx + ebp*1], 0
jmp short loc_72b515
loc_72b510:
sub cl, al
mov byte ptr [ebx + ebp*1], cl
loc_72b515:
inc ebx
cmp ebx, 020h
jl near ptr loc_72b105
mov eax, dword ptr ds:[TempBufferIndicesStored]
xor esi, esi
cmp eax, esi
pop ebp
pop ebx
je near ptr loc_72b617
mov eax, dword ptr ds:[_RwEngineInstance]
push esi
push 8
call dword ptr [eax + 020h]
mov ecx, dword ptr ds:[_RwEngineInstance]
push 1
push 6
call dword ptr [ecx + 020h]
mov edx, dword ptr ds:[_RwEngineInstance]
push esi
push 0Eh
call dword ptr [edx + 020h]
mov eax, dword ptr ds:[_RwEngineInstance]
push 1
push 010h
call dword ptr [eax + 020h]
mov ecx, dword ptr ds:[_RwEngineInstance]
push 5
push 0Ah
call dword ptr [ecx + 020h]
mov edx, dword ptr ds:[_RwEngineInstance]
push 6
push 0Bh
call dword ptr [edx + 020h]
mov eax, dword ptr ds:[_RwEngineInstance]
push 1
push 0Ch
call dword ptr [eax + 020h]
mov ecx, dword ptr ds:[_RwEngineInstance]
push esi
push 1
call dword ptr [ecx + 020h]
mov edx, dword ptr ds:[TempBufferVerticesStored]
add esp, 040h
push 8
push esi
push edx
push offset TempVertexBuffer
call near ptr _Z15RwIm3DTransformP18RxObjSpace3DVertexjP11RwMatrixTagj
add esp, 010h
test eax, eax
je short loc_72b5ca
mov eax, dword ptr ds:[TempBufferIndicesStored]
push eax
push offset TempBufferRenderIndexList
push 1
call near ptr _Z28RwIm3DRenderIndexedPrimitive15RwPrimitiveTypePti
add esp, 0Ch
call near ptr _Z9RwIm3DEndv
loc_72b5ca:
mov ecx, dword ptr ds:[_RwEngineInstance]
push 1
push 8
call dword ptr [ecx + 020h]
mov edx, dword ptr ds:[_RwEngineInstance]
push 1
push 6
call dword ptr [edx + 020h]
mov eax, dword ptr ds:[_RwEngineInstance]
push 5
push 0Ah
call dword ptr [eax + 020h]
mov ecx, dword ptr ds:[_RwEngineInstance]
push 6
push 0Bh
call dword ptr [ecx + 020h]
mov edx, dword ptr ds:[_RwEngineInstance]
push esi
push 0Eh
call dword ptr [edx + 020h]
mov eax, dword ptr ds:[_RwEngineInstance]
push esi
push 0Ch
call dword ptr [eax + 020h]
add esp, 030h
loc_72b617:
mov dword ptr ds:[TempBufferIndicesStored], esi
mov dword ptr ds:[TempBufferVerticesStored], esi
loc_72b623:
pop edi
pop esi
loc_72b625:
add esp, 02Ch
ret
db 090h,090h,090h,090h,090h,090h,090h
.text ends
end
