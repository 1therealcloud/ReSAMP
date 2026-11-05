.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _RpAtomicGetWorldBoundingSphere:near
extern _RpLightGetConeAngle:near
extern _RwEngineInstance:byte
extern _Z13RwFrameGetLTMP7RwFrame:near
extern __rwD3D9VSGetNormalInLocalSpace:near
extern __rwD3D9VSGetPointInLocalSpace:near
extern __rwD3D9VSGetRadiusInLocalSpace:near
extern fOne:byte
extern unk_863e2c:byte
extern unk_875290:byte
public __rxD3D9VertexShaderDefaultLightingCallBack
public loc_7611a3
public loc_7611ab
public loc_7611c6
public loc_7611cd
public loc_761210
public loc_761243
public loc_761262
public loc_76126a
public loc_761293
public loc_7612b0
public loc_76136d
public loc_761383
public loc_761388
public loc_76139e
public loc_7613ba
public loc_7613c1
public loc_7613d2
public loc_761405
public loc_76141f
public loc_761425
public loc_76143f
public loc_761492
public loc_7614a7
public loc_7614ac
public loc_7614b2
public loc_7614b4
public loc_7614cf
public loc_76150f
public loc_761527
public loc_76153d
public loc_76154b
public loc_7615a8
public loc_7615c1
public loc_7615e5
public loc_7615e9
public loc_7615f9
public loc_761676
public loc_761687
public loc_7616e2
public loc_76170c
public loc_76170f
.text segment byte public use32 'CODE'
__rxD3D9VertexShaderDefaultLightingCallBack:
mov eax, dword ptr [esp + 010h]
sub esp, 0CCh
xor edx, edx
mov cl, byte ptr [eax + 1]
push ebx
push ebp
push esi
push edi
mov edi, dword ptr [esp + 0E4h]
and cl, 0F0h
cmp edi, 1
mov byte ptr [eax], dl
mov byte ptr [eax + 1], cl
jne short loc_7611a3
mov eax, dword ptr [esp + 0E0h]
mov ecx, dword ptr [eax + 018h]
jmp short loc_7611ab
loc_7611a3:
mov eax, dword ptr ds:[_RwEngineInstance]
mov ecx, dword ptr [eax + 4]
loc_7611ab:
mov eax, dword ptr [ecx + 8]
mov esi, dword ptr [esp + 0E8h]
test al, 8
mov dword ptr [esi], edx
mov dword ptr [esi + 4], edx
mov dword ptr [esi + 8], edx
je short loc_7611c6
mov dword ptr [esi + 0Ch], edx
jmp short loc_7611cd
loc_7611c6:
mov dword ptr [esi + 0Ch], 03F800000h
loc_7611cd:
test al, 020h
je near ptr loc_76170c
mov ecx, dword ptr ds:[_RwEngineInstance]
mov ecx, dword ptr [ecx + 4]
cmp ecx, edx
je near ptr loc_76170c
cmp edi, 1
mov dword ptr [esp + 01Ch], edx
mov dword ptr [esp + 05Ch], edx
mov dword ptr [esp + 09Ch], edx
jne near ptr loc_7613c1
shr eax, 4
and eax, edi
lea edi, [ecx + 03Ch]
xor ebx, ebx
mov ebp, eax
mov ecx, dword ptr [edi]
cmp ecx, edi
je short loc_76126a
loc_761210:
lea eax, [ecx - 034h]
cmp eax, edx
je short loc_761262
test byte ptr [eax + 2], 1
je short loc_761262
xor edx, edx
mov dl, byte ptr [eax + 1]
dec edx
je short loc_761243
dec edx
jne short loc_761262
fld dword ptr [eax + 018h]
fadd dword ptr [esi]
fstp dword ptr [esi]
fld dword ptr [eax + 01Ch]
fadd dword ptr [esi + 4]
fstp dword ptr [esi + 4]
fld dword ptr [eax + 020h]
fadd dword ptr [esi + 8]
fstp dword ptr [esi + 8]
jmp short loc_761262
loc_761243:
test ebp, ebp
je short loc_761262
mov edx, dword ptr [esp + 01Ch]
cmp edx, 0Fh
jae short loc_761262
mov dword ptr [esp + edx*4 + 020h], eax
mov eax, dword ptr [esp + 01Ch]
inc eax
mov ebx, 1
mov dword ptr [esp + 01Ch], eax
loc_761262:
mov ecx, dword ptr [ecx]
xor edx, edx
cmp ecx, edi
jne short loc_761210
loc_76126a:
cmp ebp, edx
je near ptr loc_7613ba
mov eax, dword ptr ds:[_RwEngineInstance]
inc word ptr [eax + 0Ah]
mov eax, dword ptr [esp + 0E0h]
add eax, 064h
mov ecx, dword ptr [eax]
cmp ecx, eax
mov dword ptr [esp + 010h], ecx
je near ptr loc_7613ba
loc_761293:
mov ecx, dword ptr [esp + 010h]
mov eax, dword ptr [ecx + 8]
mov ecx, dword ptr [eax + 040h]
add eax, 040h
mov dword ptr [esp + 018h], ecx
cmp ecx, eax
mov dword ptr [esp + 014h], eax
je near ptr loc_76139e
loc_7612b0:
mov edx, dword ptr [esp + 018h]
mov edi, dword ptr [edx + 8]
test edi, edi
je near ptr loc_761388
test byte ptr [edi + 2], 1
je near ptr loc_761388
mov eax, dword ptr ds:[_RwEngineInstance]
mov ax, word ptr [eax + 0Ah]
cmp word ptr [edi + 03Ch], ax
je near ptr loc_761388
mov ecx, dword ptr [edi + 4]
mov word ptr [edi + 03Ch], ax
push ecx
call near ptr _Z13RwFrameGetLTMP7RwFrame
mov edx, dword ptr [esp + 0E4h]
mov ebp, eax
push edx
add ebp, 030h
call near ptr _RpAtomicGetWorldBoundingSphere
fld dword ptr [eax]
fsub dword ptr [ebp]
fld dword ptr [eax + 4]
fsub dword ptr [ebp + 4]
fld dword ptr [eax + 8]
fsub dword ptr [ebp + 8]
fld dword ptr [edi + 014h]
fadd dword ptr [eax + 0Ch]
fld st(2)
fmul st(0), st(3)
add esp, 8
fld st(4)
fmul st(0), st(5)
faddp st(1), st(0)
fld st(2)
fmul st(0), st(3)
faddp st(1), st(0)
fld st(1)
fmul st(0), st(2)
fcompp
fstp st(0)
fstp st(0)
fnstsw ax
fstp st(0)
and eax, 04100h
fstp st(0)
jne short loc_761388
mov al, byte ptr [edi + 1]
cmp al, 080h
je short loc_76136d
jbe short loc_761388
cmp al, 082h
ja short loc_761388
mov eax, dword ptr [esp + 09Ch]
cmp eax, 0Fh
jae short loc_761388
mov dword ptr [esp + eax*4 + 0A0h], edi
mov eax, dword ptr [esp + 09Ch]
inc eax
mov dword ptr [esp + 09Ch], eax
jmp short loc_761383
loc_76136d:
mov eax, dword ptr [esp + 05Ch]
cmp eax, 0Fh
jae short loc_761388
mov dword ptr [esp + eax*4 + 060h], edi
mov eax, dword ptr [esp + 05Ch]
inc eax
mov dword ptr [esp + 05Ch], eax
loc_761383:
mov ebx, 1
loc_761388:
mov eax, dword ptr [esp + 018h]
mov ecx, dword ptr [esp + 014h]
mov eax, dword ptr [eax]
cmp eax, ecx
mov dword ptr [esp + 018h], eax
jne near ptr loc_7612b0
loc_76139e:
mov ecx, dword ptr [esp + 010h]
mov edx, dword ptr [esp + 0E0h]
mov eax, dword ptr [ecx]
lea ecx, [edx + 064h]
cmp eax, ecx
mov dword ptr [esp + 010h], eax
jne near ptr loc_761293
loc_7613ba:
mov eax, ebx
jmp near ptr loc_7614b4
loc_7613c1:
lea ebp, [ecx + 03Ch]
xor edi, edi
mov ebx, 0Fh
mov ecx, dword ptr [ebp]
cmp ecx, ebp
je short loc_761425
loc_7613d2:
lea eax, [ecx - 034h]
test eax, eax
je short loc_76141f
test byte ptr [eax + 2], 2
je short loc_76141f
xor edx, edx
mov dl, byte ptr [eax + 1]
dec edx
je short loc_761405
dec edx
jne short loc_76141f
fld dword ptr [eax + 018h]
fadd dword ptr [esi]
fstp dword ptr [esi]
fld dword ptr [eax + 01Ch]
fadd dword ptr [esi + 4]
fstp dword ptr [esi + 4]
fld dword ptr [eax + 020h]
fadd dword ptr [esi + 8]
fstp dword ptr [esi + 8]
jmp short loc_76141f
loc_761405:
mov edx, dword ptr [esp + 01Ch]
cmp edx, ebx
jae short loc_76141f
mov dword ptr [esp + edx*4 + 020h], eax
mov eax, dword ptr [esp + 01Ch]
inc eax
mov edi, 1
mov dword ptr [esp + 01Ch], eax
loc_76141f:
mov ecx, dword ptr [ecx]
cmp ecx, ebp
jne short loc_7613d2
loc_761425:
mov eax, dword ptr ds:[_RwEngineInstance]
inc word ptr [eax + 0Ah]
mov eax, dword ptr [esp + 0E0h]
mov edx, dword ptr [eax + 040h]
lea ebp, [eax + 040h]
cmp edx, ebp
je short loc_7614b2
loc_76143f:
mov eax, dword ptr [edx + 8]
test eax, eax
je short loc_7614ac
test byte ptr [eax + 2], 2
je short loc_7614ac
mov ecx, dword ptr ds:[_RwEngineInstance]
mov cx, word ptr [ecx + 0Ah]
cmp word ptr [eax + 03Ch], cx
je short loc_7614ac
mov word ptr [eax + 03Ch], cx
mov cl, byte ptr [eax + 1]
cmp cl, 080h
je short loc_761492
jbe short loc_7614ac
cmp cl, 082h
ja short loc_7614ac
mov ecx, dword ptr [esp + 09Ch]
cmp ecx, ebx
jae short loc_7614ac
mov dword ptr [esp + ecx*4 + 0A0h], eax
mov eax, dword ptr [esp + 09Ch]
inc eax
mov dword ptr [esp + 09Ch], eax
jmp short loc_7614a7
loc_761492:
mov ecx, dword ptr [esp + 05Ch]
cmp ecx, ebx
jae short loc_7614ac
mov dword ptr [esp + ecx*4 + 060h], eax
mov eax, dword ptr [esp + 05Ch]
inc eax
mov dword ptr [esp + 05Ch], eax
loc_7614a7:
mov edi, 1
loc_7614ac:
mov edx, dword ptr [edx]
cmp edx, ebp
jne short loc_76143f
loc_7614b2:
mov eax, edi
loc_7614b4:
add esi, 010h
test eax, eax
je near ptr loc_76170f
mov eax, dword ptr [esp + 01Ch]
test eax, eax
je short loc_761527
xor ebp, ebp
test eax, eax
jbe short loc_76150f
xor ebx, ebx
loc_7614cf:
mov edi, dword ptr [esp + ebp*4 + 020h]
mov edx, dword ptr [edi + 4]
push edx
call near ptr _Z13RwFrameGetLTMP7RwFrame
add eax, 020h
push esi
push eax
call near ptr __rwD3D9VSGetNormalInLocalSpace
mov dword ptr [esi + 0Ch], ebx
mov eax, dword ptr [edi + 018h]
add esi, 010h
add esp, 0Ch
mov dword ptr [esi], eax
mov ecx, dword ptr [edi + 01Ch]
mov eax, dword ptr [esp + 01Ch]
mov dword ptr [esi + 4], ecx
mov edx, dword ptr [edi + 020h]
mov dword ptr [esi + 0Ch], ebx
mov dword ptr [esi + 8], edx
add esi, 010h
inc ebp
cmp ebp, eax
jb short loc_7614cf
loc_76150f:
mov edi, dword ptr [esp + 0ECh]
mov dl, byte ptr [esp + 01Ch]
mov al, byte ptr [edi]
mov cl, al
xor cl, dl
and cl, 0Fh
xor cl, al
mov byte ptr [edi], cl
loc_761527:
mov eax, dword ptr [esp + 05Ch]
mov ebp, dword ptr [esp + 010h]
test eax, eax
je near ptr loc_7615c1
xor ebx, ebx
test eax, eax
jbe short loc_7615a8
loc_76153d:
mov edi, dword ptr [esp + ebx*4 + 060h]
test bl, 3
jne short loc_76154b
mov ebp, esi
add esi, 010h
loc_76154b:
mov edx, dword ptr [edi + 4]
push edx
call near ptr _Z13RwFrameGetLTMP7RwFrame
add eax, 030h
push esi
push eax
call near ptr __rwD3D9VSGetPointInLocalSpace
xor eax, eax
add esp, 0Ch
mov dword ptr [esi + 0Ch], eax
mov ecx, dword ptr [edi + 018h]
add esi, 010h
push ebp
mov dword ptr [esi], ecx
mov edx, dword ptr [edi + 01Ch]
mov dword ptr [esi + 4], edx
mov ecx, dword ptr [edi + 020h]
mov dword ptr [esi + 8], ecx
mov dword ptr [esi + 0Ch], eax
fld dword ptr [edi + 014h]
push ecx
add esi, 010h
fstp dword ptr [esp]
call near ptr __rwD3D9VSGetRadiusInLocalSpace
fld dword ptr ds:[fOne]
fdiv dword ptr [ebp]
mov eax, dword ptr [esp + 064h]
add esp, 8
add ebp, 4
inc ebx
cmp ebx, eax
fstp dword ptr [ebp - 4]
jb short loc_76153d
loc_7615a8:
mov eax, dword ptr [esp + 0ECh]
mov cl, byte ptr [esp + 05Ch]
shl cl, 4
mov dl, byte ptr [eax]
xor dl, cl
and dl, 0Fh
xor dl, cl
mov byte ptr [eax], dl
loc_7615c1:
mov eax, dword ptr [esp + 09Ch]
test eax, eax
je near ptr loc_76170f
mov ecx, dword ptr [esp + 09Ch]
xor eax, eax
xor ebx, ebx
test ecx, ecx
jbe near ptr loc_7616e2
jmp short loc_7615e9
loc_7615e5:
mov eax, dword ptr [esp + 014h]
loc_7615e9:
mov edi, dword ptr [esp + ebx*4 + 0A0h]
test al, 3
jne short loc_7615f9
mov ebp, esi
add esi, 010h
loc_7615f9:
inc eax
mov dword ptr [esp + 014h], eax
mov eax, dword ptr [edi + 4]
push eax
call near ptr _Z13RwFrameGetLTMP7RwFrame
add eax, 030h
push esi
push eax
call near ptr __rwD3D9VSGetPointInLocalSpace
mov dword ptr [esi + 0Ch], 0
mov ecx, dword ptr [edi + 4]
push ecx
add esi, 010h
call near ptr _Z13RwFrameGetLTMP7RwFrame
add eax, 020h
push esi
push eax
call near ptr __rwD3D9VSGetNormalInLocalSpace
mov dword ptr [esi + 0Ch], 0
push edi
add esi, 010h
call near ptr _RpLightGetConeAngle
mov al, byte ptr [edi + 1]
add esp, 01Ch
cmp al, 081h
fcos
je short loc_761676
fcom dword ptr ds:[unk_863e2c]
fnstsw ax
and eax, 0100h
je short loc_761676
fld dword ptr ds:[fOne]
fsub st(0), st(1)
fdivr dword ptr ds:[fOne]
fst dword ptr [esi]
fxch st(1)
fchs
fmul st(0), st(1)
fstp dword ptr [esi + 4]
fstp st(0)
jmp short loc_761687
loc_761676:
fchs
fmul dword ptr ds:[unk_875290]
mov dword ptr [esi], 04479FFFFh
fstp dword ptr [esi + 4]
loc_761687:
mov dword ptr [esi + 8], 03F000000h
mov dword ptr [esi + 0Ch], 0
mov edx, dword ptr [edi + 018h]
add esi, 010h
push ebp
mov dword ptr [esi], edx
mov eax, dword ptr [edi + 01Ch]
mov dword ptr [esi + 4], eax
mov ecx, dword ptr [edi + 020h]
mov dword ptr [esi + 8], ecx
mov dword ptr [esi + 0Ch], 0
fld dword ptr [edi + 014h]
push ecx
add esi, 010h
fstp dword ptr [esp]
call near ptr __rwD3D9VSGetRadiusInLocalSpace
fld dword ptr ds:[fOne]
fdiv dword ptr [ebp]
mov eax, dword ptr [esp + 0A4h]
add esp, 8
add ebp, 4
inc ebx
cmp ebx, eax
fstp dword ptr [ebp - 4]
jb near ptr loc_7615e5
loc_7616e2:
mov edi, dword ptr [esp + 0ECh]
mov cl, byte ptr [esp + 09Ch]
mov al, byte ptr [edi + 1]
mov dl, al
xor dl, cl
and dl, 0Fh
xor dl, al
mov eax, esi
mov byte ptr [edi + 1], dl
pop edi
pop esi
pop ebp
pop ebx
add esp, 0CCh
ret
loc_76170c:
add esi, 010h
loc_76170f:
mov eax, esi
pop edi
pop esi
pop ebp
pop ebx
add esp, 0CCh
ret
db 090h,090h,090h,090h
.text ends
end
