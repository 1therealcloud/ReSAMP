.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern Camera:byte
extern _RwEngineInstance:byte
extern _ZN10CPlaceable14AllocateMatrixEv:near
extern _ZN6CTimer14m_FrameCounterE:byte
extern _ZN6CWorld19ProcessVerticalLineERK7CVectorfR9CColPointRP7CEntitybbbbbbP15CStoredCollPoly:near
extern _ZN7CSprite15CalcScreenCoorsERK5RwV3dPS0_PfS4_bb:near
extern _ZN7CSprite16InitSpriteBufferEv:near
extern _ZN7CSprite17FlushSpriteBufferEv:near
extern _ZN7CSprite26RenderBufferedOneXLUSpriteEfffffhhhsfh:near
extern _ZN8CWeather8WetRoadsE:byte
extern _ZNK16CSimpleTransform12UpdateMatrixEP7CMatrix:near
extern _ZmlRK7CMatrixRK7CVector:near
extern __ftol2:near
extern _rasterRoadsignfont:byte
extern fOne:byte
extern fZero:byte
extern g_blendDistInv_:byte
extern g_blendDist_:byte
extern unk_858b8c:byte
extern unk_858f34:byte
extern unk_858f80:byte
extern unk_85adbc:byte
extern unk_b6f02c:byte
extern unk_b6f03c:byte
extern unk_c3e00c:byte
extern unk_c3e088:byte
extern unk_c3e08e:byte
extern unk_c3ef8e:byte
public _ZN8CCoronas17RenderReflectionsEv
public loc_6fb650
public loc_6fb662
public loc_6fb6d5
public loc_6fb6f0
public loc_6fb71c
public loc_6fb747
public loc_6fb75e
public loc_6fb7a0
public loc_6fb7d1
public loc_6fb7dc
public loc_6fb80f
public loc_6fb814
public loc_6fb898
public loc_6fb8c6
public loc_6fb8ed
public loc_6fb904
public loc_6fb9b0
public loc_6fb9b2
.text segment byte public use32 'CODE'
_ZN8CCoronas17RenderReflectionsEv:
fld dword ptr ds:[_ZN8CWeather8WetRoadsE]
sub esp, 06Ch
fcomp dword ptr ds:[fZero]
push ebx
fnstsw ax
test ah, 041h
jp short loc_6fb662
mov eax, offset unk_c3e08e
db 08Dh,064h,024h,00h ; lea esp, [esp]
loc_6fb650:
and byte ptr [eax], 0FBh
add eax, 03Ch
cmp eax, offset unk_c3ef8e
jl short loc_6fb650
pop ebx
add esp, 06Ch
ret
loc_6fb662:
push ebp
push esi
push edi
call near ptr _ZN7CSprite16InitSpriteBufferEv
mov eax, dword ptr ds:[_RwEngineInstance]
push 0
push 0Eh
call dword ptr [eax + 020h]
mov ecx, dword ptr ds:[_RwEngineInstance]
push 0
push 8
call dword ptr [ecx + 020h]
mov edx, dword ptr ds:[_RwEngineInstance]
push 0
push 6
call dword ptr [edx + 020h]
mov eax, dword ptr ds:[_RwEngineInstance]
push 1
push 0Ch
call dword ptr [eax + 020h]
mov ecx, dword ptr ds:[_RwEngineInstance]
push 2
push 0Ah
call dword ptr [ecx + 020h]
mov edx, dword ptr ds:[_RwEngineInstance]
push 2
push 0Bh
call dword ptr [edx + 020h]
mov eax, dword ptr ds:[unk_c3e00c]
mov ecx, dword ptr [eax]
mov edx, dword ptr ds:[_RwEngineInstance]
push ecx
push 1
call dword ptr [edx + 020h]
add esp, 038h
xor ebp, ebp
mov esi, offset unk_c3e088
mov bl, 4
loc_6fb6d5:
mov eax, dword ptr [esi - 024h]
test eax, eax
je near ptr loc_6fb9b2
cmp byte ptr [esi], 0
ja short loc_6fb6f0
mov al, byte ptr [esi - 1]
test al, al
jbe near ptr loc_6fb9b2
loc_6fb6f0:
mov al, byte ptr [esi + 3]
test al, al
je near ptr loc_6fb9b2
mov edi, dword ptr [esi + 8]
test edi, edi
je short loc_6fb747
mov eax, dword ptr [edi + 014h]
test eax, eax
jne short loc_6fb71c
mov ecx, edi
call near ptr _ZN10CPlaceable14AllocateMatrixEv
mov eax, dword ptr [edi + 014h]
push eax
lea ecx, [edi + 4]
call near ptr _ZNK16CSimpleTransform12UpdateMatrixEP7CMatrix
loc_6fb71c:
mov edi, dword ptr [edi + 014h]
lea ecx, [esi - 030h]
push ecx
lea edx, [esp + 048h]
push edi
push edx
call near ptr _ZmlRK7CMatrixRK7CVector
mov ecx, dword ptr [eax]
mov dword ptr [esp + 02Ch], ecx
mov edx, dword ptr [eax + 4]
mov dword ptr [esp + 030h], edx
mov eax, dword ptr [eax + 8]
add esp, 0Ch
mov dword ptr [esp + 028h], eax
jmp short loc_6fb75e
loc_6fb747:
lea ecx, [esi - 030h]
mov edx, dword ptr [ecx]
mov eax, dword ptr [ecx + 4]
mov ecx, dword ptr [ecx + 8]
mov dword ptr [esp + 020h], edx
mov dword ptr [esp + 024h], eax
mov dword ptr [esp + 028h], ecx
loc_6fb75e:
test byte ptr [esi + 6], bl
je short loc_6fb7a0
mov edx, dword ptr ds:[_ZN6CTimer14m_FrameCounterE]
add edx, ebp
test dl, 0Fh
jne short loc_6fb7dc
push 0
push 0
push 1
push 0
push 0
push 0
push 1
lea eax, [esp + 030h]
push eax
lea ecx, [esp + 070h]
push ecx
lea edx, [esp + 044h]
push 0C47A0000h
push edx
call near ptr _ZN6CWorld19ProcessVerticalLineERK7CVectorfR9CColPointRP7CEntitybbbbbbP15CStoredCollPoly
add esp, 02Ch
test al, al
je short loc_6fb7dc
jmp short loc_6fb7d1
loc_6fb7a0:
push 0
push 0
push 1
push 0
push 0
push 0
push 1
lea eax, [esp + 030h]
push eax
lea ecx, [esp + 070h]
push ecx
lea edx, [esp + 044h]
push 0C47A0000h
push edx
call near ptr _ZN6CWorld19ProcessVerticalLineERK7CVectorfR9CColPointRP7CEntitybbbbbbP15CStoredCollPoly
add esp, 02Ch
test al, al
je short loc_6fb7dc
or byte ptr [esi + 6], bl
loc_6fb7d1:
fld dword ptr [esp + 028h]
fsub dword ptr [esp + 058h]
fstp dword ptr [esi - 0Ch]
loc_6fb7dc:
test byte ptr [esi + 6], bl
je near ptr loc_6fb9b2
mov eax, dword ptr [esi - 0Ch]
mov dword ptr [esp + 010h], eax
fld dword ptr [esp + 010h]
fcomp dword ptr ds:[g_blendDist_]
fnstsw ax
test ah, 5
jp near ptr loc_6fb9b2
mov eax, dword ptr ds:[unk_b6f03c]
test eax, eax
je short loc_6fb80f
add eax, 030h
jmp short loc_6fb814
loc_6fb80f:
mov eax, offset unk_b6f02c
loc_6fb814:
fld dword ptr [esp + 028h]
fsub dword ptr [esp + 010h]
fcomp dword ptr [eax + 8]
fnstsw ax
test ah, 041h
jp near ptr loc_6fb9b2
mov ecx, dword ptr [esp + 020h]
fld dword ptr [esp + 010h]
mov edx, dword ptr [esp + 024h]
db 0DCh,0C0h ; fadd st(0), st(0)
mov eax, dword ptr [esp + 028h]
push 1
fsubr dword ptr [esp + 02Ch]
mov dword ptr [esp + 03Ch], ecx
push 1
lea ecx, [esp + 020h]
push ecx
mov dword ptr [esp + 048h], edx
mov dword ptr [esp + 04Ch], eax
fstp dword ptr [esp + 04Ch]
lea edx, [esp + 028h]
push edx
lea eax, [esp + 03Ch]
push eax
lea ecx, [esp + 04Ch]
push ecx
call near ptr _ZN7CSprite15CalcScreenCoorsERK5RwV3dPS0_PfS4_bb
add esp, 018h
test al, al
je near ptr loc_6fb9b2
fld dword ptr [esi - 014h]
fmul dword ptr ds:[unk_858f34]
fld dword ptr ds:[unk_85adbc]
fcomp st(1)
fnstsw ax
test ah, 5
jp short loc_6fb898
fstp st(0)
fld dword ptr ds:[unk_85adbc]
loc_6fb898:
fld dword ptr [esp + 034h]
fcomp st(1)
fnstsw ax
test ah, 5
jp near ptr loc_6fb9b0
fmul dword ptr ds:[unk_858b8c]
fld dword ptr [esp + 034h]
fcomp st(1)
fnstsw ax
test ah, 5
jp short loc_6fb8c6
fstp st(0)
fld dword ptr ds:[fOne]
jmp short loc_6fb904
loc_6fb8c6:
fld dword ptr [esp + 034h]
fsub st(0), st(1)
fdivrp st(1), st(0)
fsubr dword ptr ds:[fOne]
fld dword ptr ds:[fOne]
fcomp st(1)
fnstsw ax
test ah, 5
jp short loc_6fb8ed
fstp st(0)
fld dword ptr ds:[fOne]
jmp short loc_6fb904
loc_6fb8ed:
fld dword ptr ds:[fZero]
fcomp st(1)
fnstsw ax
test ah, 041h
jne short loc_6fb904
fstp st(0)
fld dword ptr ds:[fZero]
loc_6fb904:
fld dword ptr ds:[_ZN8CWeather8WetRoadsE]
fmul st(0), st(1)
fld dword ptr ds:[g_blendDist_]
fsub dword ptr [esp + 010h]
fmulp st(1), st(0)
fmul dword ptr ds:[unk_858f80]
fmul dword ptr ds:[g_blendDistInv_]
call near ptr __ftol2
fstp st(0)
mov edx, dword ptr ds:[Camera]
fld dword ptr [edx + 080h]
movzx edx, byte ptr [esi - 3]
push 0FFh
fdivr dword ptr ds:[fOne]
push ecx
movzx ecx, byte ptr [esi - 2]
movsx eax, ax
fstp dword ptr [esp]
imul ecx, eax
imul edx, eax
fld dword ptr [esp + 020h]
fmul dword ptr [esi - 01Ch]
db 0DCh,0C0h ; fadd st(0), st(0)
push 080h
sar ecx, 8
push ecx
movzx ecx, byte ptr [esi - 4]
imul ecx, eax
mov eax, dword ptr [esp + 040h]
sar edx, 8
push edx
mov edx, dword ptr ds:[_RwEngineInstance]
sar ecx, 8
push ecx
mov ecx, dword ptr [esp + 044h]
sub esp, 0Ch
fstp dword ptr [esp + 8]
fld dword ptr [esp + 040h]
fmul dword ptr [esi - 01Ch]
fmul dword ptr ds:[unk_858f34]
fstp dword ptr [esp + 4]
fld dword ptr [edx + 018h]
fstp dword ptr [esp]
push eax
push ecx
call near ptr _ZN7CSprite26RenderBufferedOneXLUSpriteEfffffhhhsfh
add esp, 02Ch
jmp short loc_6fb9b2
loc_6fb9b0:
fstp st(0)
loc_6fb9b2:
add esi, 03Ch
inc ebp
cmp esi, offset _rasterRoadsignfont
jl near ptr loc_6fb6d5
call near ptr _ZN7CSprite17FlushSpriteBufferEv
mov edx, dword ptr ds:[_RwEngineInstance]
push 5
push 0Ah
call dword ptr [edx + 020h]
mov eax, dword ptr ds:[_RwEngineInstance]
push 6
push 0Bh
call dword ptr [eax + 020h]
mov ecx, dword ptr ds:[_RwEngineInstance]
push 0
push 0Ch
call dword ptr [ecx + 020h]
mov edx, dword ptr ds:[_RwEngineInstance]
push 1
push 8
call dword ptr [edx + 020h]
mov eax, dword ptr ds:[_RwEngineInstance]
push 1
push 6
call dword ptr [eax + 020h]
add esp, 028h
pop edi
pop esi
pop ebp
pop ebx
add esp, 06Ch
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
