.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern Camera:byte
extern TheCamera:byte
extern _Z24RwCameraSetNearClipPlaneP8RwCameraf:near
extern _ZN10CModelInfo16ms_modelInfoPtrsE:byte
extern _ZN10CPlaceable14AllocateMatrixEv:near
extern _ZN6CTimer12ms_fTimeStepE:byte
extern _ZN6CWorld13pIgnoreEntityE:byte
extern _ZN7CEntity11GetColModelEv:near
extern _ZNK16CSimpleTransform12UpdateMatrixEP7CMatrix:near
extern fOne:byte
extern gCurDistForCam:byte
extern sub_51a5d0:near
extern unk_858b8c:byte
extern unk_858cc4:byte
extern unk_8ccb80:byte
extern unk_8ccb90:byte
extern unk_8ccdfc:byte
extern unk_8cce00:byte
extern unk_8cce04:byte
extern unk_8cce08:byte
extern unk_8cce0c:byte
extern unk_8cce10:byte
extern unk_8cce14:byte
extern unk_8cce18:byte
extern unk_b6ec6c:byte
extern unk_b6fe88:byte
extern unk_b700dc:byte
extern unk_b700e0:byte
extern unk_b700e4:byte
extern unk_b700e8:byte
extern unk_b700ec:byte
extern unk_b700f0:byte
public sub_520190
public loc_520260
public loc_52027a
public loc_52027c
public loc_520282
public loc_520298
public loc_5202be
public loc_5202cb
public loc_520309
public loc_520333
public loc_52034b
public loc_5203b2
public loc_5203c5
public loc_5203ec
public loc_5203ee
public loc_5203ef
public loc_520404
public loc_52041e
public loc_52043d
public loc_52046e
public loc_5204a3
public loc_5204f8
public loc_5204fc
public loc_52051c
public loc_52054a
public loc_5205bf
public loc_5205cb
public loc_5205e6
public loc_520603
public loc_520684
.text segment byte public use32 'CODE'
sub_520190:
sub esp, 024h
push ebx
push ebp
mov ebp, dword ptr [esp + 030h]
fld dword ptr [ebp]
push edi
mov edi, dword ptr [esp + 038h]
fsub dword ptr [edi]
mov edx, dword ptr ds:[unk_b6fe88]
mov bl, byte ptr ds:[unk_8ccb80]
cmp bl, 0Ah
fstp dword ptr [esp + 018h]
mov byte ptr [esp + 0Fh], 0
fld dword ptr [ebp + 4]
fsub dword ptr [edi + 4]
fstp dword ptr [esp + 01Ch]
fld dword ptr [ebp + 8]
fsub dword ptr [edi + 8]
fst dword ptr [esp + 020h]
fmul dword ptr [esp + 020h]
fld dword ptr [esp + 01Ch]
fmul dword ptr [esp + 01Ch]
faddp st(1), st(0)
fld dword ptr [esp + 018h]
fmul dword ptr [esp + 018h]
faddp st(1), st(0)
fsqrt
fmul dword ptr [edx]
fmul dword ptr ds:[unk_8ccb90]
fstp dword ptr [esp + 038h]
jb near ptr loc_5203ef
push esi
mov esi, dword ptr ds:[_ZN6CWorld13pIgnoreEntityE]
test esi, esi
je near ptr loc_5203ee
mov al, byte ptr [esi + 036h]
and al, 7
cmp al, 2
jne near ptr loc_52034b
mov eax, dword ptr [esi + 0594h]
test eax, eax
jne near ptr loc_52034b
movsx ecx, word ptr [esi + 022h]
cmp ecx, dword ptr ds:[unk_b700f0]
je short loc_520298
mov ecx, esi
call near ptr _ZN7CEntity11GetColModelEv
mov eax, dword ptr [eax + 02Ch]
test eax, eax
mov dword ptr ds:[unk_b700ec], 042C80000h
je short loc_520282
movsx edx, word ptr [eax]
test edx, edx
jle short loc_520282
mov ecx, dword ptr [eax + 8]
add ecx, 0Ch
jmp short loc_520260
db 08Dh,0A4h,024h,00h,00h,00h,00h ; lea esp, [esp]
nop
loc_520260:
fld dword ptr [ecx - 4]
fsub dword ptr [ecx]
fcom dword ptr ds:[unk_b700ec]
fnstsw ax
test ah, 5
jp short loc_52027a
fstp dword ptr ds:[unk_b700ec]
jmp short loc_52027c
loc_52027a:
fstp st(0)
loc_52027c:
add ecx, 014h
dec edx
jne short loc_520260
loc_520282:
movsx edx, word ptr [esi + 022h]
mov bl, byte ptr ds:[unk_8ccb80]
mov dword ptr ds:[unk_b700f0], edx
mov edx, dword ptr ds:[unk_b6fe88]
loc_520298:
mov eax, dword ptr [esi + 014h]
test eax, eax
jne short loc_5202be
mov ecx, esi
call near ptr _ZN10CPlaceable14AllocateMatrixEv
mov eax, dword ptr [esi + 014h]
push eax
lea ecx, [esi + 4]
call near ptr _ZNK16CSimpleTransform12UpdateMatrixEP7CMatrix
mov edx, dword ptr ds:[unk_b6fe88]
mov bl, byte ptr ds:[unk_8ccb80]
loc_5202be:
mov eax, dword ptr [esi + 014h]
test eax, eax
lea ecx, [eax + 030h]
jne short loc_5202cb
lea ecx, [esi + 4]
loc_5202cb:
fld dword ptr [edi]
fsub dword ptr [ecx]
fld dword ptr [edi + 4]
fsub dword ptr [ecx + 4]
fld dword ptr [edi + 8]
fsub dword ptr [ecx + 8]
fmul dword ptr [eax + 028h]
fxch st(1)
fmul dword ptr [eax + 024h]
faddp st(1), st(0)
fxch st(1)
fmul dword ptr [eax + 020h]
faddp st(1), st(0)
fsub dword ptr ds:[unk_b700ec]
fld dword ptr ds:[unk_858cc4]
fcomp st(1)
fnstsw ax
test ah, 041h
jne short loc_520309
fstp st(0)
fld dword ptr ds:[unk_858cc4]
loc_520309:
fcom dword ptr [edx + 4]
fnstsw ax
test ah, 041h
jne short loc_520333
fstp st(0)
fld dword ptr [edx + 4]
fcomp dword ptr [esp + 03Ch]
fnstsw ax
test ah, 5
jp near ptr loc_5203ee
mov ecx, dword ptr [edx + 4]
mov dword ptr [esp + 03Ch], ecx
jmp near ptr loc_5203ee
loc_520333:
fcom dword ptr [esp + 03Ch]
fnstsw ax
test ah, 5
jp near ptr loc_5203ec
fstp dword ptr [esp + 03Ch]
jmp near ptr loc_5203ee
loc_52034b:
movsx eax, word ptr [esi + 022h]
mov ecx, dword ptr [eax*4 + _ZN10CModelInfo16ms_modelInfoPtrsE]
mov eax, dword ptr [ecx + 014h]
fld dword ptr [eax + 0Ch]
fsub dword ptr [eax]
fld dword ptr [eax + 010h]
fsub dword ptr [eax + 4]
fld dword ptr [eax + 014h]
fsub dword ptr [eax + 8]
fstp dword ptr [esp + 030h]
fxch st(1)
fmul dword ptr ds:[unk_858b8c]
fstp dword ptr [esp + 028h]
fmul dword ptr ds:[unk_858b8c]
fstp dword ptr [esp + 02Ch]
fld dword ptr [esp + 030h]
fmul dword ptr ds:[unk_858b8c]
fld dword ptr [esp + 028h]
fcomp dword ptr [esp + 02Ch]
fnstsw ax
test ah, 5
jp short loc_5203b2
fld dword ptr [esp + 028h]
fcomp st(1)
fnstsw ax
test ah, 5
jp short loc_5203c5
fstp st(0)
fld dword ptr [esp + 028h]
jmp short loc_5203c5
loc_5203b2:
fld dword ptr [esp + 02Ch]
fcomp st(1)
fnstsw ax
test ah, 5
jp short loc_5203c5
fstp st(0)
fld dword ptr [esp + 02Ch]
loc_5203c5:
fcom dword ptr [edx + 4]
fnstsw ax
test ah, 041h
jne near ptr loc_520333
fstp st(0)
fld dword ptr [edx + 4]
fcomp dword ptr [esp + 03Ch]
fnstsw ax
test ah, 5
jp short loc_5203ee
mov eax, dword ptr [edx + 4]
mov dword ptr [esp + 03Ch], eax
jmp short loc_5203ee
loc_5203ec:
fstp st(0)
loc_5203ee:
pop esi
loc_5203ef:
fld dword ptr [esp + 038h]
fcomp dword ptr [edx + 4]
fnstsw ax
test ah, 041h
jne short loc_520404
mov ecx, dword ptr [edx + 4]
mov dword ptr [esp + 038h], ecx
loc_520404:
fld dword ptr [esp + 038h]
fcomp dword ptr ds:[unk_8cce18]
fnstsw ax
test ah, 5
jp short loc_52041e
mov eax, dword ptr ds:[unk_8cce18]
mov dword ptr [esp + 038h], eax
loc_52041e:
cmp bl, 9
mov ecx, dword ptr [edx + 8]
mov dword ptr [esp + 014h], ecx
ja short loc_52046e
cmp bl, 3
fld dword ptr ds:[unk_8cce14]
ja short loc_52043d
fstp st(0)
fld dword ptr ds:[unk_8cce10]
loc_52043d:
fld dword ptr [ebp]
fsub dword ptr [edi]
fld dword ptr [ebp + 4]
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
fdivr st(0), st(1)
fstp dword ptr [esp + 014h]
fstp st(0)
loc_52046e:
cmp bl, 0Ah
mov byte ptr [esp + 034h], 0
jb short loc_5204a3
mov eax, dword ptr ds:[_ZN6CWorld13pIgnoreEntityE]
test eax, eax
je short loc_5204a3
mov dl, byte ptr [eax + 036h]
and dl, 7
cmp dl, 2
jne short loc_5204a3
cmp dword ptr [eax + 0590h], 9
jne short loc_5204a3
mov eax, dword ptr ds:[unk_8cce0c]
mov byte ptr [esp + 034h], 1
mov dword ptr [esp + 014h], eax
loc_5204a3:
mov eax, dword ptr [esp + 014h]
mov ecx, dword ptr [esp + 038h]
lea edx, [esp + 010h]
push edx
push eax
push ecx
lea edx, [esp + 030h]
push edx
push edi
mov dword ptr ds:[unk_b6ec6c], ecx
push ebp
mov ecx, offset TheCamera
call near ptr sub_51a5d0
test al, al
je short loc_5204f8
fld dword ptr [esp + 010h]
mov ecx, dword ptr ds:[unk_b6fe88]
fcomp dword ptr [ecx + 0Ch]
mov bl, 1
fnstsw ax
test ah, 041h
jp short loc_5204fc
mov eax, dword ptr [ecx + 010h]
mov ecx, dword ptr ds:[Camera]
push eax
push ecx
call near ptr _Z24RwCameraSetNearClipPlaneP8RwCameraf
add esp, 8
jmp short loc_5204fc
loc_5204f8:
mov bl, byte ptr [esp + 0Fh]
loc_5204fc:
fld dword ptr [esp + 010h]
fcomp dword ptr ds:[gCurDistForCam]
fnstsw ax
test ah, 5
jp short loc_52051c
mov edx, dword ptr [esp + 010h]
mov dword ptr ds:[gCurDistForCam], edx
jmp near ptr loc_5205e6
loc_52051c:
test byte ptr ds:[unk_b700e8], 1
jne short loc_52054a
or dword ptr ds:[unk_b700e8], 1
mov dword ptr ds:[unk_b700dc], 0
mov dword ptr ds:[unk_b700e0], 0
mov dword ptr ds:[unk_b700e4], 0
loc_52054a:
fld dword ptr [ebp]
fsub dword ptr ds:[unk_b700dc]
fld dword ptr [ebp + 4]
fsub dword ptr ds:[unk_b700e0]
fld dword ptr [ebp + 8]
fsub dword ptr ds:[unk_b700e4]
fld st(0)
fmul st(0), st(1)
fld st(2)
fmul st(0), st(3)
faddp st(1), st(0)
fld st(3)
fmul st(0), st(4)
faddp st(1), st(0)
fld dword ptr ds:[unk_8cce08]
fmul dword ptr ds:[unk_8cce08]
fcompp
fstp st(0)
fnstsw ax
fstp st(0)
test ah, 5
fstp st(0)
jp short loc_5205cb
mov eax, dword ptr ds:[unk_b6fe88]
fld dword ptr ds:[_ZN6CTimer12ms_fTimeStepE]
fmul dword ptr [eax + 014h]
fld dword ptr [esp + 010h]
fsub dword ptr ds:[gCurDistForCam]
fmulp st(1), st(0)
fcom dword ptr ds:[unk_8cce04]
fnstsw ax
test ah, 041h
jne short loc_5205bf
fstp st(0)
fld dword ptr ds:[unk_8cce04]
loc_5205bf:
fadd dword ptr ds:[gCurDistForCam]
fstp dword ptr ds:[gCurDistForCam]
loc_5205cb:
mov ecx, ebp
mov edx, dword ptr [ecx]
mov dword ptr ds:[unk_b700dc], edx
mov eax, dword ptr [ecx + 4]
mov dword ptr ds:[unk_b700e0], eax
mov ecx, dword ptr [ecx + 8]
mov dword ptr ds:[unk_b700e4], ecx
loc_5205e6:
fld dword ptr ds:[gCurDistForCam]
fcomp dword ptr ds:[fOne]
fnstsw ax
test ah, 041h
jne short loc_520603
mov dword ptr ds:[gCurDistForCam], 03F800000h
loc_520603:
fld dword ptr [esp + 018h]
fmul dword ptr ds:[gCurDistForCam]
fld dword ptr [esp + 01Ch]
fmul dword ptr ds:[gCurDistForCam]
fld dword ptr [esp + 020h]
fmul dword ptr ds:[gCurDistForCam]
fstp dword ptr [esp + 020h]
fxch st(1)
fadd dword ptr [edi]
fstp dword ptr [esp + 024h]
mov edx, dword ptr [esp + 024h]
fadd dword ptr [edi + 4]
fstp dword ptr [esp + 028h]
fld dword ptr [esp + 020h]
mov eax, dword ptr [esp + 028h]
fadd dword ptr [edi + 8]
mov dword ptr [ebp], edx
mov dword ptr [ebp + 4], eax
mov al, byte ptr [esp + 034h]
test al, al
fstp dword ptr [esp + 02Ch]
mov ecx, dword ptr [esp + 02Ch]
mov dword ptr [ebp + 8], ecx
je short loc_520684
fld dword ptr ds:[gCurDistForCam]
fcomp dword ptr ds:[unk_8cce00]
fnstsw ax
test ah, 5
jp short loc_520684
mov edx, dword ptr ds:[unk_8ccdfc]
mov eax, dword ptr ds:[Camera]
push edx
push eax
call near ptr _Z24RwCameraSetNearClipPlaneP8RwCameraf
add esp, 8
loc_520684:
pop edi
pop ebp
mov al, bl
pop ebx
add esp, 024h
ret 8
db 090h
.text ends
end
