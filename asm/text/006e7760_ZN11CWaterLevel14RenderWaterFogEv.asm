.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern TempVertexBuffer:byte
extern _RwEngineInstance:byte
extern _RwIm3DRenderPrimitive:near
extern _Z15RwIm3DTransformP18RxObjSpace3DVertexjP11RwMatrixTagj:near
extern _Z9RwIm3DEndv:near
extern _ZN11CWaterLevel17m_bWaterFogScriptE:byte
extern _ZN12CPostEffects28ImmediateModeRenderStatesSetEv:near
extern _ZN12CPostEffects29m_fWaterFXStartUnderWaternessE:byte
extern _ZN12CPostEffects30ImmediateModeRenderStatesStoreEv:near
extern _ZN12CPostEffects32ImmediateModeRenderStatesReStoreEv:near
extern _ZN12CPostEffects8DrawQuadEffffhhhhP8RwRaster:near
extern _ZN6CTimer12ms_fTimeStepE:byte
extern _ZN8CWeather14UnderWaternessE:byte
extern __ftol2:near
extern fOne:byte
extern fZero:byte
extern unk_8d37d4:byte
extern unk_8d37e0:byte
extern unk_8d37e4:byte
extern unk_8d37e8:byte
extern unk_8d37ea:byte
extern unk_8d37eb:byte
extern unk_8d37ec:byte
extern unk_8d37ee:byte
extern unk_8d37ef:byte
extern unk_8d37f0:byte
extern unk_c17044:byte
extern unk_c17048:byte
extern unk_c21188:byte
extern unk_c21214:byte
extern unk_c212a0:byte
extern unk_c2132c:byte
extern unk_c213b8:byte
extern unk_c228e4:byte
extern unk_c228e8:byte
extern unk_c228ec:byte
extern unk_c228f0:byte
extern unk_c4d95c:byte
extern unk_c4d960:byte
extern unk_c4d970:byte
extern unk_c81338:byte
public _ZN11CWaterLevel14RenderWaterFogEv
public loc_6e77ab
public loc_6e77b6
public loc_6e7816
public loc_6e7822
public loc_6e787a
public loc_6e7922
public loc_6e7984
public loc_6e7986
public loc_6e7a22
public loc_6e7a24
public loc_6e7a95
public loc_6e7a9d
public loc_6e7ad0
public loc_6e7b07
public loc_6e7b12
public loc_6e7b14
.text segment byte public use32 'CODE'
_ZN11CWaterLevel14RenderWaterFogEv:
mov al, byte ptr ds:[unk_8d37d4]
sub esp, 058h
push ebx
xor ebx, ebx
db 03Ah,0C3h ; cmp al, bl
je near ptr loc_6e7b14
cmp byte ptr ds:[_ZN11CWaterLevel17m_bWaterFogScriptE], bl
je near ptr loc_6e7b14
fld dword ptr ds:[_ZN8CWeather14UnderWaternessE]
fcomp dword ptr ds:[_ZN12CPostEffects29m_fWaterFXStartUnderWaternessE]
fnstsw ax
test ah, 1
je short loc_6e77ab
fild dword ptr ds:[unk_8d37e0]
fmul dword ptr ds:[unk_c81338]
call near ptr __ftol2
cmp eax, ebx
mov dword ptr [esp + 8], eax
jne short loc_6e77b6
loc_6e77ab:
mov dword ptr ds:[unk_c228e4], ebx
pop ebx
add esp, 058h
ret
loc_6e77b6:
fild dword ptr [esp + 8]
mov al, byte ptr ds:[unk_c228e8]
db 03Ah,0C3h ; cmp al, bl
push esi
fstp dword ptr [esp + 0Ch]
push edi
fld dword ptr ds:[unk_8d37e4]
mov edi, dword ptr ds:[unk_c228e4]
fdiv dword ptr [esp + 010h]
mov dword ptr [esp + 030h], edi
mov dword ptr ds:[unk_c228e4], ebx
fstp dword ptr [esp + 02Ch]
je short loc_6e7822
fld dword ptr ds:[_ZN6CTimer12ms_fTimeStepE]
fmul dword ptr ds:[unk_8d37f0]
fadd dword ptr ds:[unk_c228ec]
fst dword ptr ds:[unk_c228ec]
fcomp dword ptr ds:[fOne]
fnstsw ax
test ah, 041h
jne short loc_6e7816
mov dword ptr ds:[unk_c228ec], 03F800000h
loc_6e7816:
mov dword ptr ds:[unk_c228f0], 042200000h
jmp short loc_6e787a
loc_6e7822:
fld dword ptr ds:[unk_c228f0]
fsub dword ptr ds:[_ZN6CTimer12ms_fTimeStepE]
fst dword ptr ds:[unk_c228f0]
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 041h
jp short loc_6e787a
fld dword ptr ds:[_ZN6CTimer12ms_fTimeStepE]
mov dword ptr ds:[unk_c228f0], 0
fmul dword ptr ds:[unk_8d37f0]
fsubr dword ptr ds:[unk_c228ec]
fst dword ptr ds:[unk_c228ec]
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 5
jp short loc_6e787a
mov dword ptr ds:[unk_c228ec], 0
loc_6e787a:
fld dword ptr ds:[unk_c228ec]
mov byte ptr ds:[unk_c228e8], bl
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 041h
jne near ptr loc_6e7922
movzx eax, byte ptr ds:[unk_8d37ef]
mov dword ptr [esp + 018h], eax
fild dword ptr [esp + 018h]
fmul dword ptr ds:[unk_c228ec]
call near ptr __ftol2
mov dword ptr [esp + 018h], eax
fild dword ptr [esp + 018h]
fmul dword ptr ds:[unk_c81338]
call near ptr __ftol2
mov esi, eax
call near ptr _ZN12CPostEffects30ImmediateModeRenderStatesStoreEv
call near ptr _ZN12CPostEffects28ImmediateModeRenderStatesSetEv
fild dword ptr ds:[unk_c17048]
mov eax, dword ptr ds:[unk_8d37ec]
xor ecx, ecx
mov cl, byte ptr ds:[unk_8d37ee]
push ebx
xor edx, edx
push esi
mov dl, ah
push ecx
push edx
push eax
sub esp, 8
fstp dword ptr [esp + 4]
fild dword ptr ds:[unk_c17044]
fstp dword ptr [esp]
push ebx
push ebx
call near ptr _ZN12CPostEffects8DrawQuadEffffhhhhP8RwRaster
add esp, 024h
call near ptr _ZN12CPostEffects32ImmediateModeRenderStatesReStoreEv
fld dword ptr ds:[unk_c228ec]
fcomp dword ptr ds:[fOne]
fnstsw ax
test ah, 044h
jnp near ptr loc_6e7b12
loc_6e7922:
call near ptr _ZN12CPostEffects30ImmediateModeRenderStatesStoreEv
call near ptr _ZN12CPostEffects28ImmediateModeRenderStatesSetEv
mov eax, dword ptr ds:[_RwEngineInstance]
push 1
push 6
call dword ptr [eax + 020h]
mov ecx, dword ptr ds:[_RwEngineInstance]
push ebx
push 1
call dword ptr [ecx + 020h]
fld dword ptr ds:[fOne]
fsub dword ptr ds:[unk_c228ec]
movzx edx, byte ptr ds:[unk_8d37eb]
add esp, 010h
fmul dword ptr [esp + 010h]
xor esi, esi
mov dword ptr [esp + 028h], edx
call near ptr __ftol2
xor edx, edx
cmp edi, ebx
mov dword ptr [esp + 010h], eax
mov dword ptr [esp + 018h], edx
jle near ptr loc_6e7b07
mov ecx, dword ptr ds:[unk_8d37e8]
push ebp
jmp short loc_6e7986
loc_6e7984:
xor ebx, ebx
loc_6e7986:
cmp eax, ebx
fld dword ptr [edx*4 + unk_c213b8]
movsx ebp, word ptr [edx*2 + unk_c21188]
fstp dword ptr [esp + 010h]
mov dword ptr [esp + 018h], ebp
movsx ebp, word ptr [edx*2 + unk_c21214]
fild dword ptr [esp + 018h]
mov dword ptr [esp + 020h], ebp
movsx ebp, word ptr [edx*2 + unk_c212a0]
fst dword ptr [esp + 038h]
fild dword ptr [esp + 020h]
mov dword ptr [esp + 024h], ebp
movsx ebp, word ptr [edx*2 + unk_c2132c]
fst dword ptr [esp + 050h]
fild dword ptr [esp + 024h]
mov dword ptr [esp + 028h], ebp
fst dword ptr [esp + 03Ch]
fld st(1)
fstp dword ptr [esp + 054h]
fst dword ptr [esp + 040h]
fild dword ptr [esp + 028h]
fst dword ptr [esp + 018h]
mov ebp, dword ptr [esp + 018h]
fstp dword ptr [esp + 058h]
fld st(2)
mov dword ptr [esp + 060h], ebp
fstp dword ptr [esp + 044h]
mov dword ptr [esp + 064h], ebp
fxch st(1)
fstp dword ptr [esp + 05Ch]
fstp dword ptr [esp + 048h]
fstp dword ptr [esp + 04Ch]
jle near ptr loc_6e7ad0
mov ebp, dword ptr [esp + 02Ch]
shl ebp, 8
mov dword ptr [esp + 018h], eax
loc_6e7a22:
xor edi, edi
loc_6e7a24:
mov edx, dword ptr [esp + edi*1 + 038h]
lea eax, [esi + esi*8]
shl eax, 2
mov dword ptr [eax + TempVertexBuffer], edx
mov edx, dword ptr [esp + edi*1 + 050h]
mov dword ptr [eax + unk_c4d95c], edx
mov edx, dword ptr [esp + 010h]
mov dword ptr [eax + unk_c4d960], edx
movzx edx, cl
or edx, ebp
shl edx, 8
movzx ebx, ch
or edx, ebx
movzx ebx, byte ptr ds:[unk_8d37ea]
shl edx, 8
or edx, ebx
inc esi
cmp esi, 07FEh
mov dword ptr [eax + unk_c4d970], edx
jne short loc_6e7a9d
push 8
push 0
push esi
push offset TempVertexBuffer
call near ptr _Z15RwIm3DTransformP18RxObjSpace3DVertexjP11RwMatrixTagj
add esp, 010h
test eax, eax
je short loc_6e7a95
push 3
call near ptr _RwIm3DRenderPrimitive
add esp, 4
call near ptr _Z9RwIm3DEndv
loc_6e7a95:
mov ecx, dword ptr ds:[unk_8d37e8]
xor esi, esi
loc_6e7a9d:
add edi, 4
cmp edi, 018h
jl near ptr loc_6e7a24
fld dword ptr [esp + 010h]
mov eax, dword ptr [esp + 018h]
fadd dword ptr [esp + 030h]
dec eax
mov dword ptr [esp + 018h], eax
fstp dword ptr [esp + 010h]
jne near ptr loc_6e7a22
mov edi, dword ptr [esp + 034h]
mov eax, dword ptr [esp + 014h]
mov edx, dword ptr [esp + 01Ch]
loc_6e7ad0:
inc edx
cmp edx, edi
mov dword ptr [esp + 01Ch], edx
jl near ptr loc_6e7984
test esi, esi
pop ebp
jle short loc_6e7b07
push 8
push 0
push esi
push offset TempVertexBuffer
call near ptr _Z15RwIm3DTransformP18RxObjSpace3DVertexjP11RwMatrixTagj
add esp, 010h
test eax, eax
je short loc_6e7b07
push 3
call near ptr _RwIm3DRenderPrimitive
add esp, 4
call near ptr _Z9RwIm3DEndv
loc_6e7b07:
pop edi
pop esi
pop ebx
add esp, 058h
jmp near ptr _ZN12CPostEffects32ImmediateModeRenderStatesReStoreEv
loc_6e7b12:
pop edi
pop esi
loc_6e7b14:
pop ebx
add esp, 058h
ret
db 090h,090h,090h,090h,090h,090h,090h
.text ends
end
