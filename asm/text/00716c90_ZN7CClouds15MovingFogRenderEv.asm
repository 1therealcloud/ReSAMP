.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern CPlaceable__getRightVector:near
extern TempVertexBuffer:byte
extern TheCamera:byte
extern _RwEngineInstance:byte
extern _RwIm3DRenderPrimitive:near
extern _Z13FindPlayerPedi:near
extern _Z15RwIm3DTransformP18RxObjSpace3DVertexjP11RwMatrixTagj:near
extern _Z9RwIm3DEndv:near
extern _ZN10CCullZones12PlayerNoRainEv:near
extern _ZN10CCullZones9CamNoRainEv:near
extern _ZN12CPostEffects28ImmediateModeRenderStatesSetEv:near
extern _ZN12CPostEffects29m_fWaterFXStartUnderWaternessE:byte
extern _ZN12CPostEffects30ImmediateModeRenderStatesStoreEv:near
extern _ZN12CPostEffects32ImmediateModeRenderStatesReStoreEv:near
extern _ZN5CGame8currAreaE:byte
extern _ZN6CTimer12ms_fTimeStepE:byte
extern _ZN8CWeather14UnderWaternessE:byte
extern __ftol2:near
extern _texCloudmasked:byte
extern fOne:byte
extern fZero:byte
extern sub_50e420:near
extern sub_716b10:near
extern unk_858b8c:byte
extern unk_864e08:byte
extern unk_8d5798:byte
extern unk_b7c4ca:byte
extern unk_b7c4cc:byte
extern unk_b7c4ce:byte
extern unk_c4d95c:byte
extern unk_c4d960:byte
extern unk_c4d970:byte
extern unk_c4d974:byte
extern unk_c4d978:byte
extern unk_c6c158:byte
extern unk_c6c2bc:byte
extern unk_c6d320:byte
extern unk_c6d324:byte
extern unk_c6d898:byte
extern unk_c6e93c:byte
extern unk_c6e954:byte
extern unk_c812fc:byte
public _ZN7CClouds15MovingFogRenderEv
public loc_716d17
public loc_716d3e
public loc_716d5b
public loc_716d5f
public loc_716def
public loc_716e07
public loc_716e22
public loc_716e30
public loc_716ed3
public loc_716f0e
public loc_716f54
public loc_716f97
public loc_716fd0
public loc_716fd8
public loc_716fdc
public loc_717048
public loc_71704a
public loc_717065
public loc_7170a2
.text segment byte public use32 'CODE'
_ZN7CClouds15MovingFogRenderEv:
fld dword ptr ds:[unk_c812fc]
sub esp, 060h
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 044h
jnp near ptr loc_716d5b
mov eax, dword ptr ds:[_ZN5CGame8currAreaE]
test eax, eax
jne near ptr loc_716d5b
push -1
call near ptr _Z13FindPlayerPedi
mov cl, byte ptr [eax + 02Fh]
add esp, 4
test cl, cl
jne near ptr loc_716d5b
fld dword ptr ds:[_ZN6CTimer12ms_fTimeStepE]
fmul dword ptr ds:[unk_864e08]
fstp dword ptr [esp + 024h]
call near ptr _ZN10CCullZones9CamNoRainEv
test al, al
je short loc_716d17
call near ptr _ZN10CCullZones12PlayerNoRainEv
test al, al
je short loc_716d17
fld dword ptr ds:[unk_8d5798]
fsub dword ptr [esp + 024h]
fst dword ptr ds:[unk_8d5798]
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 5
jp short loc_716d3e
mov dword ptr ds:[unk_8d5798], 0
jmp short loc_716d3e
loc_716d17:
fld dword ptr ds:[unk_8d5798]
fadd dword ptr [esp + 024h]
fst dword ptr ds:[unk_8d5798]
fcomp dword ptr ds:[fOne]
fnstsw ax
test ah, 041h
jne short loc_716d3e
mov dword ptr ds:[unk_8d5798], 03F800000h
loc_716d3e:
fld dword ptr ds:[_ZN8CWeather14UnderWaternessE]
fcomp dword ptr ds:[_ZN12CPostEffects29m_fWaterFXStartUnderWaternessE]
fnstsw ax
test ah, 1
jne short loc_716d5f
mov dword ptr ds:[unk_8d5798], 0
loc_716d5b:
add esp, 060h
ret
loc_716d5f:
fld dword ptr ds:[unk_8d5798]
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 044h
jnp short loc_716d5b
push ebx
push ebp
push esi
push edi
lea eax, [esp + 058h]
push eax
mov ecx, offset TheCamera
call near ptr sub_50e420
lea ecx, [esp + 064h]
push ecx
mov ecx, offset TheCamera
call near ptr CPlaceable__getRightVector
call near ptr _ZN12CPostEffects30ImmediateModeRenderStatesStoreEv
call near ptr _ZN12CPostEffects28ImmediateModeRenderStatesSetEv
mov edx, dword ptr ds:[_RwEngineInstance]
push 1
push 6
call dword ptr [edx + 020h]
mov eax, dword ptr ds:[_texCloudmasked]
mov ecx, dword ptr [eax]
mov edx, dword ptr ds:[_RwEngineInstance]
push ecx
push 1
call dword ptr [edx + 020h]
mov eax, dword ptr ds:[_RwEngineInstance]
push 2
push 9
call dword ptr [eax + 020h]
movzx ebp, word ptr ds:[unk_b7c4ca]
add ebp, 084h
mov ecx, 0FFh
add esp, 018h
xor esi, esi
cmp ebp, ecx
mov dword ptr [esp + 030h], ebp
jle short loc_716def
mov dword ptr [esp + 030h], ecx
mov ebp, ecx
loc_716def:
movzx eax, word ptr ds:[unk_b7c4cc]
add eax, 084h
cmp eax, ecx
mov dword ptr [esp + 038h], eax
jle short loc_716e07
mov dword ptr [esp + 038h], ecx
loc_716e07:
movzx ebx, word ptr ds:[unk_b7c4ce]
add ebx, 084h
cmp ebx, ecx
mov dword ptr [esp + 034h], ebx
jle short loc_716e22
mov dword ptr [esp + 034h], ecx
mov ebx, ecx
loc_716e22:
xor eax, eax
mov dword ptr [esp + 03Ch], eax
mov edi, offset unk_c6c2bc
db 08Dh,049h,00h ; lea ecx, [ecx]
loc_716e30:
mov cl, byte ptr [eax + unk_c6c158]
test cl, cl
je near ptr loc_717065
fld dword ptr [eax*4 + unk_c6d320]
mov ecx, dword ptr [edi - 4]
fmul dword ptr ds:[unk_858b8c]
mov edx, dword ptr [edi]
mov dword ptr [esp + 010h], ecx
mov ecx, dword ptr [edi + 4]
fld st(0)
mov dword ptr [esp + 014h], edx
fld dword ptr [esp + 058h]
mov dword ptr [esp + 018h], ecx
fmul st(0), st(2)
fstp dword ptr [esp + 04Ch]
fld dword ptr [esp + 05Ch]
fmul st(0), st(2)
fstp dword ptr [esp + 050h]
fld dword ptr [esp + 060h]
fmul st(0), st(2)
fstp dword ptr [esp + 054h]
fstp st(1)
fld dword ptr [esp + 064h]
fmul st(0), st(1)
fstp dword ptr [esp + 040h]
fld dword ptr [esp + 068h]
fmul st(0), st(1)
fstp dword ptr [esp + 044h]
fld dword ptr [esp + 06Ch]
fmul st(0), st(1)
fstp dword ptr [esp + 048h]
fstp st(0)
fld dword ptr ds:[unk_c812fc]
fmul dword ptr [eax*4 + unk_c6d898]
fmul dword ptr ds:[unk_8d5798]
call near ptr __ftol2
mov edx, dword ptr [esp + 038h]
shl eax, 8
or eax, ebp
shl eax, 8
or eax, edx
shl eax, 8
mov ebp, eax
or ebp, ebx
mov ebx, offset unk_c6e93c
loc_716ed3:
mov eax, dword ptr [ebx]
test eax, eax
jne short loc_716f0e
fld dword ptr [esp + 040h]
mov dword ptr [esp + 02Ch], eax
fadd dword ptr [esp + 04Ch]
fadd dword ptr [esp + 010h]
fstp dword ptr [esp + 01Ch]
fld dword ptr [esp + 044h]
fadd dword ptr [esp + 050h]
fadd dword ptr [esp + 014h]
fstp dword ptr [esp + 020h]
fld dword ptr [esp + 048h]
fadd dword ptr [esp + 054h]
fadd dword ptr [esp + 018h]
jmp near ptr loc_716fd0
loc_716f0e:
cmp eax, 1
jne short loc_716f54
fld dword ptr [esp + 040h]
mov dword ptr [esp + 028h], 03F800000h
fadd dword ptr [esp + 010h]
mov dword ptr [esp + 02Ch], 0
fsub dword ptr [esp + 04Ch]
fstp dword ptr [esp + 01Ch]
fld dword ptr [esp + 044h]
fadd dword ptr [esp + 014h]
fsub dword ptr [esp + 050h]
fstp dword ptr [esp + 020h]
fld dword ptr [esp + 048h]
fadd dword ptr [esp + 018h]
fsub dword ptr [esp + 054h]
jmp near ptr loc_716fd8
loc_716f54:
cmp eax, 2
jne short loc_716f97
fld dword ptr [esp + 010h]
mov dword ptr [esp + 028h], 03F800000h
fsub dword ptr [esp + 040h]
mov dword ptr [esp + 02Ch], 03F800000h
fsub dword ptr [esp + 04Ch]
fstp dword ptr [esp + 01Ch]
fld dword ptr [esp + 014h]
fsub dword ptr [esp + 044h]
fsub dword ptr [esp + 050h]
fstp dword ptr [esp + 020h]
fld dword ptr [esp + 018h]
fsub dword ptr [esp + 048h]
fsub dword ptr [esp + 054h]
jmp short loc_716fd8
loc_716f97:
cmp eax, 3
jne short loc_716fdc
fld dword ptr [esp + 010h]
mov dword ptr [esp + 02Ch], 03F800000h
fsub dword ptr [esp + 040h]
fadd dword ptr [esp + 04Ch]
fstp dword ptr [esp + 01Ch]
fld dword ptr [esp + 014h]
fsub dword ptr [esp + 044h]
fadd dword ptr [esp + 050h]
fstp dword ptr [esp + 020h]
fld dword ptr [esp + 018h]
fsub dword ptr [esp + 048h]
fadd dword ptr [esp + 054h]
loc_716fd0:
mov dword ptr [esp + 028h], 0
loc_716fd8:
fstp dword ptr [esp + 024h]
loc_716fdc:
mov edx, dword ptr [esp + 01Ch]
mov ecx, dword ptr [esp + 020h]
lea eax, [esi + esi*8]
shl eax, 2
mov dword ptr [eax + TempVertexBuffer], edx
mov edx, dword ptr [esp + 024h]
mov dword ptr [eax + unk_c4d95c], ecx
mov ecx, dword ptr [esp + 028h]
mov dword ptr [eax + unk_c4d960], edx
mov edx, dword ptr [esp + 02Ch]
inc esi
cmp esi, 07FEh
mov dword ptr [eax + unk_c4d970], ebp
mov dword ptr [eax + unk_c4d974], ecx
mov dword ptr [eax + unk_c4d978], edx
jne short loc_71704a
push 9
push 0
push esi
push offset TempVertexBuffer
call near ptr _Z15RwIm3DTransformP18RxObjSpace3DVertexjP11RwMatrixTagj
add esp, 010h
test eax, eax
je short loc_717048
push 3
call near ptr _RwIm3DRenderPrimitive
add esp, 4
call near ptr _Z9RwIm3DEndv
loc_717048:
xor esi, esi
loc_71704a:
add ebx, 4
cmp ebx, offset unk_c6e954
jl near ptr loc_716ed3
mov ebp, dword ptr [esp + 030h]
mov eax, dword ptr [esp + 03Ch]
mov ebx, dword ptr [esp + 034h]
loc_717065:
inc eax
add edi, 0Ch
cmp edi, offset unk_c6d324
mov dword ptr [esp + 03Ch], eax
jl near ptr loc_716e30
test esi, esi
jle short loc_7170a2
push 9
push 0
push esi
push offset TempVertexBuffer
call near ptr _Z15RwIm3DTransformP18RxObjSpace3DVertexjP11RwMatrixTagj
add esp, 010h
test eax, eax
je short loc_7170a2
push 3
call near ptr _RwIm3DRenderPrimitive
add esp, 4
call near ptr _Z9RwIm3DEndv
loc_7170a2:
call near ptr _ZN12CPostEffects32ImmediateModeRenderStatesReStoreEv
pop edi
pop esi
pop ebp
pop ebx
add esp, 060h
jmp near ptr sub_716b10
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
