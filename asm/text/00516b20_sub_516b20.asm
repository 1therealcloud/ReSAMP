.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern CVector__Magnitude:near
extern CVector__Sub:near
extern Camera:byte
extern _Z24RwCameraSetNearClipPlaneP8RwCameraf:near
extern _ZN10CModelInfo16ms_modelInfoPtrsE:byte
extern _ZN11CWaterLevel13GetWaterLevelEfffPfbP7CVector:near
extern _ZN7CCamera21CalculateGroundHeightEj:near
extern _ZNK16CPedIntelligence11GetTaskSwimEv:near
extern _ZNK16CPedIntelligence14GetTaskJetPackEv:near
extern __ftol2:near
extern _max:near
extern gCurDistForCam:byte
extern sub_4154a0:near
extern sub_4c7170:near
extern sub_516b00:near
extern sub_6011b0:near
extern unk_858628:byte
extern unk_858b8c:byte
extern unk_858c58:byte
extern unk_8595ec:byte
extern unk_85991c:byte
extern unk_8cccd0:byte
extern unk_8cccd4:byte
extern unk_8cccd8:byte
extern unk_8cccdc:byte
extern unk_8ccce0:byte
extern unk_8ccce4:byte
extern unk_8ccce8:byte
extern unk_8cccec:byte
extern unk_8cccf0:byte
extern unk_8cccf4:byte
extern unk_8cccf8:byte
extern unk_8cccfc:byte
extern unk_8ccd00:byte
extern unk_8ccd04:byte
extern unk_8ccd08:byte
extern unk_b6ec6c:byte
extern unk_b6f081:byte
extern unk_b6f0f0:byte
extern unk_b6f19c:byte
extern unk_b6f250:byte
public sub_516b20
public loc_516b9f
public loc_516bbf
public loc_516c61
public loc_516c63
public loc_516c89
public loc_516cac
public loc_516d2f
public loc_516d31
public loc_516d44
public loc_516d6b
public loc_516d82
public loc_516dfd
public loc_516ea2
public loc_516ee1
public loc_516ef0
public loc_516f2f
public loc_516f3e
public loc_516f7e
public loc_516f8d
public loc_516fcd
public loc_516fdc
public loc_51701c
public loc_51702b
public loc_51706b
public loc_51707a
public loc_51709a
public loc_5170af
public loc_5170c4
public loc_5170e1
public loc_5170e7
public loc_5170e8
public loc_5170f0
public loc_5170f4
public loc_5170f5
.text segment byte public use32 'CODE'
sub_516b20:
sub esp, 010h
push ebx
push ebp
mov ebp, dword ptr [esp + 024h]
fld dword ptr [ebp]
push edi
mov edi, dword ptr [esp + 02Ch]
fsub dword ptr [edi]
mov ebx, ecx
fld dword ptr [ebp + 4]
mov dword ptr [esp + 0Ch], ebx
fsub dword ptr [edi + 4]
fld dword ptr [ebp + 8]
fsub dword ptr [edi + 8]
fld st(0)
fmul st(0), st(1)
fld st(2)
fmul st(0), st(3)
faddp st(1), st(0)
fld st(3)
fmul st(0), st(4)
faddp st(1), st(0)
fsqrt
fstp st(3)
fstp st(0)
fstp st(0)
fcomp dword ptr ds:[unk_8ccd08]
fnstsw ax
test ah, 041h
jne short loc_516b9f
fld dword ptr ds:[unk_8ccd04]
mov ecx, dword ptr ds:[Camera]
fmul dword ptr ds:[gCurDistForCam]
fst dword ptr [esp + 028h]
fld dword ptr [ecx + 080h]
fxch st(1)
fcompp
fnstsw ax
test ah, 041h
jne short loc_516b9f
mov eax, dword ptr [esp + 028h]
push eax
push ecx
call near ptr _Z24RwCameraSetNearClipPlaneP8RwCameraf
add esp, 8
loc_516b9f:
mov eax, dword ptr [esp + 020h]
test eax, eax
je near ptr loc_516cac
mov ecx, dword ptr [eax + 0594h]
cmp ecx, 4
je short loc_516bbf
cmp ecx, 3
jne near ptr loc_5170f5
loc_516bbf:
fld dword ptr ds:[gCurDistForCam]
fcomp dword ptr ds:[unk_8ccd00]
fnstsw ax
test ah, 041h
jne near ptr loc_516c89
push 0
mov ecx, ebx
call near ptr _ZN7CCamera21CalculateGroundHeightEj
movzx ecx, byte ptr [ebx + 059h]
imul ecx, ecx, 0238h
fld dword ptr [ecx + ebx*1 + 0318h]
fsub st(0), st(1)
fcomp dword ptr ds:[unk_8cccfc]
fnstsw ax
fstp st(0)
test ah, 041h
jne near ptr loc_5170f5
mov ecx, dword ptr ds:[Camera]
fld dword ptr [ecx + 080h]
fld dword ptr [ebp]
fsub dword ptr [edi]
fld dword ptr [ebp + 4]
fsub dword ptr [edi + 4]
fld dword ptr [ebp + 8]
fsub dword ptr [edi + 8]
fld dword ptr ds:[unk_8cccf8]
fmul dword ptr ds:[gCurDistForCam]
fstp dword ptr [esp + 028h]
fld st(0)
fmul st(0), st(1)
fld st(2)
fmul st(0), st(3)
faddp st(1), st(0)
fld st(3)
fmul st(0), st(4)
faddp st(1), st(0)
fsqrt
fstp st(3)
fstp st(0)
fstp st(0)
fmul dword ptr ds:[unk_8cccf4]
fcom dword ptr [esp + 028h]
fnstsw ax
test ah, 5
jp short loc_516c61
fstp dword ptr [esp + 028h]
jmp short loc_516c63
loc_516c61:
fstp st(0)
loc_516c63:
fld dword ptr [esp + 028h]
fcomp st(1)
fnstsw ax
fstp st(0)
test ah, 041h
jne near ptr loc_5170f5
mov edx, dword ptr [esp + 028h]
push edx
push ecx
call near ptr _Z24RwCameraSetNearClipPlaneP8RwCameraf
add esp, 8
jmp near ptr loc_5170f5
loc_516c89:
cmp ecx, 3
jne near ptr loc_5170f5
mov eax, dword ptr ds:[unk_8cccf0]
mov ecx, dword ptr ds:[Camera]
push eax
push ecx
call near ptr _Z24RwCameraSetNearClipPlaneP8RwCameraf
add esp, 8
jmp near ptr loc_5170f5
loc_516cac:
push esi
mov esi, dword ptr [esp + 028h]
test esi, esi
je near ptr loc_5170f4
test byte ptr [esi + 046Ch], 1
jne near ptr loc_516dfd
mov ecx, dword ptr [esi + 047Ch]
call near ptr sub_6011b0
mov ecx, dword ptr [esi + 047Ch]
mov bl, al
call near ptr _ZNK16CPedIntelligence11GetTaskSwimEv
test eax, eax
je near ptr loc_516d6b
cmp word ptr [eax + 0Ah], 4
mov eax, dword ptr [ebp + 8]
mov ecx, dword ptr [ebp + 4]
push 0
push 0
lea edx, [esp + 034h]
push edx
mov edx, dword ptr [ebp]
push eax
push ecx
push edx
sete bl
mov dword ptr [esp + 044h], 0
call near ptr _ZN11CWaterLevel13GetWaterLevelEfffPfbP7CVector
fld dword ptr [esp + 044h]
fsub dword ptr [ebp + 8]
mov cl, al
add esp, 018h
fabs
fcomp dword ptr ds:[unk_8cccec]
fnstsw ax
test ah, 5
jp short loc_516d2f
mov al, 1
jmp short loc_516d31
loc_516d2f:
xor al, al
loc_516d31:
test cl, cl
je short loc_516d44
test al, al
je short loc_516d44
mov eax, dword ptr ds:[unk_8ccce8]
push eax
jmp near ptr loc_5170e1
loc_516d44:
test bl, bl
je near ptr loc_5170f0
cmp dword ptr ds:[unk_b6f0f0], 1
jne near ptr loc_5170f0
mov edx, dword ptr ds:[unk_8ccce4]
mov eax, dword ptr ds:[Camera]
push edx
push eax
jmp near ptr loc_5170e8
loc_516d6b:
test bl, bl
jne short loc_516d82
mov ecx, dword ptr [esi + 047Ch]
call near ptr _ZNK16CPedIntelligence14GetTaskJetPackEv
test eax, eax
je near ptr loc_5170f0
loc_516d82:
mov ecx, dword ptr [esp + 010h]
call near ptr sub_516b00
fcomp dword ptr ds:[unk_8cccfc]
fnstsw ax
test ah, 041h
jne near ptr loc_5170f0
fld dword ptr ds:[unk_8ccce0]
push ecx
fmul dword ptr ds:[gCurDistForCam]
lea ecx, [esp + 018h]
fstp dword ptr [esp]
push edi
push ebp
push ecx
call near ptr CVector__Sub
add esp, 0Ch
mov ecx, eax
call near ptr CVector__Magnitude
fmul dword ptr ds:[unk_8cccdc]
push ecx
fstp dword ptr [esp]
call near ptr _max
fst dword ptr [esp + 034h]
mov ecx, dword ptr ds:[Camera]
fld dword ptr [ecx + 080h]
add esp, 8
fxch st(1)
fcompp
fnstsw ax
test ah, 041h
jne near ptr loc_5170f0
mov edx, dword ptr [esp + 02Ch]
push edx
jmp near ptr loc_5170e7
loc_516dfd:
movzx eax, byte ptr ds:[unk_b6f081]
imul eax, eax, 0238h
movsx ecx, word ptr [esi + 022h]
fld dword ptr [eax + unk_b6f250]
fmul dword ptr ds:[unk_858b8c]
mov edi, dword ptr [ecx*4 + _ZN10CModelInfo16ms_modelInfoPtrsE]
mov edx, dword ptr [esi + 018h]
fsubr dword ptr ds:[unk_85991c]
push edx
mov ecx, edi
fmul dword ptr ds:[unk_8595ec]
mov dword ptr [esp + 030h], 0497423F0h
fsin
fmul dword ptr ds:[unk_b6ec6c]
fstp dword ptr [esp + 028h]
call near ptr sub_4c7170
movzx ecx, byte ptr [ebx + 059h]
mov eax, dword ptr [edi + 034h]
imul ecx, ecx, 0238h
mov eax, dword ptr [eax + 02Ch]
mov eax, dword ptr [eax + 8]
add ecx, offset unk_b6f19c
lea esi, [eax + 4]
lea edx, [eax + 018h]
fld dword ptr [ecx + 0198h]
mov edi, 2
fmul dword ptr [ecx + 01A4h]
mov bl, 9
fld dword ptr [ecx + 0194h]
fmul dword ptr [ecx + 01A0h]
faddp st(1), st(0)
fld dword ptr [ecx + 019Ch]
fmul dword ptr [ecx + 0190h]
faddp st(1), st(0)
fstp dword ptr [esp + 030h]
fld dword ptr [esp + 02Ch]
loc_516ea2:
fld dword ptr [esi - 4]
mov al, byte ptr [esi + 0Dh]
db 03Ah,0C3h ; cmp al, bl
fmul dword ptr [ecx + 0190h]
fld dword ptr [esi + 4]
fmul dword ptr [ecx + 0198h]
faddp st(1), st(0)
fld dword ptr [esi]
fmul dword ptr [ecx + 0194h]
faddp st(1), st(0)
fsub dword ptr [esp + 030h]
fsub dword ptr [esi + 8]
fst dword ptr [esp + 02Ch]
jne short loc_516ee1
fld dword ptr ds:[unk_8cccd8]
fmul dword ptr [esi + 8]
fsubp st(1), st(0)
fst dword ptr [esp + 02Ch]
loc_516ee1:
fcomp st(1)
fnstsw ax
test ah, 5
jp short loc_516ef0
fstp st(0)
fld dword ptr [esp + 02Ch]
loc_516ef0:
fld dword ptr [edx + 4]
mov al, byte ptr [edx + 0Dh]
db 03Ah,0C3h ; cmp al, bl
fmul dword ptr [ecx + 0198h]
fld dword ptr [esi + 010h]
fmul dword ptr [ecx + 0190h]
faddp st(1), st(0)
fld dword ptr [ecx + 0194h]
fmul dword ptr [edx]
faddp st(1), st(0)
fsub dword ptr [esp + 030h]
fsub dword ptr [edx + 8]
fst dword ptr [esp + 02Ch]
jne short loc_516f2f
fld dword ptr ds:[unk_8cccd8]
fmul dword ptr [edx + 8]
fsubp st(1), st(0)
fst dword ptr [esp + 02Ch]
loc_516f2f:
fcomp st(1)
fnstsw ax
test ah, 5
jp short loc_516f3e
fstp st(0)
fld dword ptr [esp + 02Ch]
loc_516f3e:
fld dword ptr [edx + 018h]
mov al, byte ptr [edx + 021h]
db 03Ah,0C3h ; cmp al, bl
fmul dword ptr [ecx + 0198h]
fld dword ptr [esi + 024h]
fmul dword ptr [ecx + 0190h]
faddp st(1), st(0)
fld dword ptr [edx + 014h]
fmul dword ptr [ecx + 0194h]
faddp st(1), st(0)
fsub dword ptr [esp + 030h]
fsub dword ptr [edx + 01Ch]
fst dword ptr [esp + 02Ch]
jne short loc_516f7e
fld dword ptr ds:[unk_8cccd8]
fmul dword ptr [edx + 01Ch]
fsubp st(1), st(0)
fst dword ptr [esp + 02Ch]
loc_516f7e:
fcomp st(1)
fnstsw ax
test ah, 5
jp short loc_516f8d
fstp st(0)
fld dword ptr [esp + 02Ch]
loc_516f8d:
fld dword ptr [edx + 02Ch]
mov al, byte ptr [edx + 035h]
db 03Ah,0C3h ; cmp al, bl
fmul dword ptr [ecx + 0198h]
fld dword ptr [esi + 038h]
fmul dword ptr [ecx + 0190h]
faddp st(1), st(0)
fld dword ptr [edx + 028h]
fmul dword ptr [ecx + 0194h]
faddp st(1), st(0)
fsub dword ptr [esp + 030h]
fsub dword ptr [edx + 030h]
fst dword ptr [esp + 02Ch]
jne short loc_516fcd
fld dword ptr ds:[unk_8cccd8]
fmul dword ptr [edx + 030h]
fsubp st(1), st(0)
fst dword ptr [esp + 02Ch]
loc_516fcd:
fcomp st(1)
fnstsw ax
test ah, 5
jp short loc_516fdc
fstp st(0)
fld dword ptr [esp + 02Ch]
loc_516fdc:
fld dword ptr [edx + 040h]
mov al, byte ptr [edx + 049h]
db 03Ah,0C3h ; cmp al, bl
fmul dword ptr [ecx + 0198h]
fld dword ptr [esi + 04Ch]
fmul dword ptr [ecx + 0190h]
faddp st(1), st(0)
fld dword ptr [edx + 03Ch]
fmul dword ptr [ecx + 0194h]
faddp st(1), st(0)
fsub dword ptr [esp + 030h]
fsub dword ptr [edx + 044h]
fst dword ptr [esp + 02Ch]
jne short loc_51701c
fld dword ptr ds:[unk_8cccd8]
fmul dword ptr [edx + 044h]
fsubp st(1), st(0)
fst dword ptr [esp + 02Ch]
loc_51701c:
fcomp st(1)
fnstsw ax
test ah, 5
jp short loc_51702b
fstp st(0)
fld dword ptr [esp + 02Ch]
loc_51702b:
fld dword ptr [edx + 054h]
mov al, byte ptr [edx + 05Dh]
db 03Ah,0C3h ; cmp al, bl
fmul dword ptr [ecx + 0198h]
fld dword ptr [esi + 060h]
fmul dword ptr [ecx + 0190h]
faddp st(1), st(0)
fld dword ptr [edx + 050h]
fmul dword ptr [ecx + 0194h]
faddp st(1), st(0)
fsub dword ptr [esp + 030h]
fsub dword ptr [edx + 058h]
fst dword ptr [esp + 02Ch]
jne short loc_51706b
fld dword ptr ds:[unk_8cccd8]
fmul dword ptr [edx + 058h]
fsubp st(1), st(0)
fst dword ptr [esp + 02Ch]
loc_51706b:
fcomp st(1)
fnstsw ax
test ah, 5
jp short loc_51707a
fstp st(0)
fld dword ptr [esp + 02Ch]
loc_51707a:
add esi, 078h
add edx, 078h
dec edi
jne near ptr loc_516ea2
fcom dword ptr [esp + 024h]
fnstsw ax
test ah, 041h
jne short loc_51709a
fstp st(0)
fld dword ptr [esp + 024h]
jmp short loc_5170af
loc_51709a:
fcom dword ptr ds:[unk_8cccd4]
fnstsw ax
test ah, 5
jp short loc_5170af
fstp st(0)
fld dword ptr ds:[unk_8cccd4]
loc_5170af:
fcom dword ptr ds:[unk_8cccd0]
fnstsw ax
test ah, 041h
jne short loc_5170c4
fstp st(0)
fld dword ptr ds:[unk_8cccd0]
loc_5170c4:
fmul dword ptr ds:[unk_858628]
call near ptr __ftol2
mov dword ptr [esp + 02Ch], eax
fild dword ptr [esp + 02Ch]
push ecx
fmul dword ptr ds:[unk_858c58]
fstp dword ptr [esp]
loc_5170e1:
mov ecx, dword ptr ds:[Camera]
loc_5170e7:
push ecx
loc_5170e8:
call near ptr _Z24RwCameraSetNearClipPlaneP8RwCameraf
add esp, 8
loc_5170f0:
mov ebx, dword ptr [esp + 010h]
loc_5170f4:
pop esi
loc_5170f5:
movzx eax, byte ptr [ebx + 059h]
imul eax, eax, 0238h
lea edx, [esp + 028h]
push edx
lea ecx, [eax + ebx*1 + 0304h]
push ecx
push ebp
mov dword ptr [esp + 034h], 0497423F0h
call near ptr sub_4154a0
add esp, 0Ch
pop edi
pop ebp
pop ebx
add esp, 010h
ret 010h
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
