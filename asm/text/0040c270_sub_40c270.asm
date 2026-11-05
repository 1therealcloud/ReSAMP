.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN10CModelInfo16ms_modelInfoPtrsE:byte
extern _ZN10CStreaming12RequestModelEii:near
extern _ZN5CGame8currAreaE:byte
extern _ZN6CClock16GetIsTimeInRangeEhh:near
extern _ZN6CWorld19ms_nCurrentScanCodeE:byte
extern unk_8e4cd0:byte
extern unk_b6f118:byte
public sub_40c270
public loc_40c291
public loc_40c295
public loc_40c2ec
public loc_40c32d
public loc_40c353
public loc_40c357
public loc_40c364
public loc_40c37f
public loc_40c39a
public loc_40c3b6
public loc_40c3d1
public loc_40c3de
public loc_40c41f
public loc_40c431
public loc_40c441
public loc_40c443
public loc_40c448
.text segment byte public use32 'CODE'
sub_40c270:
push ecx
fld dword ptr [esp + 024h]
mov eax, dword ptr [esp + 8]
fmul dword ptr [esp + 024h]
mov eax, dword ptr [eax]
test eax, eax
fstp dword ptr [esp + 024h]
je near ptr loc_40c441
push ebx
push ebp
push esi
push edi
jmp short loc_40c295
loc_40c291:
mov eax, dword ptr [esp + 010h]
loc_40c295:
mov esi, dword ptr [eax]
mov ecx, dword ptr [eax + 4]
mov ax, word ptr ds:[_ZN6CWorld19ms_nCurrentScanCodeE]
cmp word ptr [esi + 02Ch], ax
mov dword ptr [esp + 010h], ecx
je near ptr loc_40c431
mov word ptr [esi + 02Ch], ax
movsx eax, word ptr [esi + 022h]
lea edx, [eax + eax*4]
cmp byte ptr [edx*4 + unk_8e4cd0], 1
je near ptr loc_40c431
mov ecx, dword ptr [esi + 01Ch]
test ch, 4
jne near ptr loc_40c431
mov dl, byte ptr [esi + 02Fh]
mov ebx, dword ptr ds:[_ZN5CGame8currAreaE]
movzx edi, dl
cmp edi, ebx
je short loc_40c2ec
cmp dl, 0Dh
jne near ptr loc_40c431
loc_40c2ec:
test ecx, 080000h
jne near ptr loc_40c431
test cl, cl
jns near ptr loc_40c431
mov ebx, dword ptr [eax*4 + _ZN10CModelInfo16ms_modelInfoPtrsE]
mov eax, dword ptr [ebx]
mov ecx, ebx
call dword ptr [eax + 014h]
test eax, eax
je short loc_40c32d
xor ecx, ecx
mov cl, byte ptr [eax + 1]
xor edx, edx
mov dl, byte ptr [eax]
push ecx
push edx
call near ptr _ZN6CClock16GetIsTimeInRangeEhh
add esp, 8
test al, al
je near ptr loc_40c431
loc_40c32d:
fld dword ptr ds:[unk_b6f118]
fmul dword ptr [ebx + 018h]
fld st(0)
fmulp st(1), st(0)
fld dword ptr [esp + 034h]
fcomp st(1)
fnstsw ax
test ah, 5
jp short loc_40c353
mov eax, dword ptr [esp + 034h]
fstp st(0)
mov dword ptr [esp + 018h], eax
jmp short loc_40c357
loc_40c353:
fstp dword ptr [esp + 018h]
loc_40c357:
mov ecx, dword ptr [esi + 014h]
test ecx, ecx
lea eax, [ecx + 030h]
jne short loc_40c364
lea eax, [esi + 4]
loc_40c364:
fld dword ptr [eax]
fcomp dword ptr [esp + 024h]
fnstsw ax
test ah, 041h
jne near ptr loc_40c431
test ecx, ecx
lea eax, [ecx + 030h]
jne short loc_40c37f
lea eax, [esi + 4]
loc_40c37f:
fld dword ptr [eax]
fcomp dword ptr [esp + 02Ch]
fnstsw ax
test ah, 5
jp near ptr loc_40c431
test ecx, ecx
lea eax, [ecx + 030h]
jne short loc_40c39a
lea eax, [esi + 4]
loc_40c39a:
fld dword ptr [eax + 4]
fcomp dword ptr [esp + 028h]
fnstsw ax
test ah, 041h
jne near ptr loc_40c431
test ecx, ecx
lea eax, [ecx + 030h]
jne short loc_40c3b6
lea eax, [esi + 4]
loc_40c3b6:
fld dword ptr [eax + 4]
fcomp dword ptr [esp + 030h]
fnstsw ax
test ah, 5
jp short loc_40c431
test ecx, ecx
lea ebp, [ecx + 030h]
jne short loc_40c443
lea ebp, [esi + 4]
lea edi, [esi + 4]
loc_40c3d1:
test ecx, ecx
lea edx, [ecx + 030h]
jne short loc_40c448
lea edx, [esi + 4]
lea eax, [esi + 4]
loc_40c3de:
fld dword ptr [esp + 020h]
fsub dword ptr [eax + 4]
fld dword ptr [esp + 020h]
fsub dword ptr [edx + 4]
fmulp st(1), st(0)
fld dword ptr [esp + 01Ch]
fsub dword ptr [edi]
fld dword ptr [esp + 01Ch]
fsub dword ptr [ebp]
fmulp st(1), st(0)
faddp st(1), st(0)
fcomp dword ptr [esp + 018h]
fnstsw ax
test ah, 5
jp short loc_40c431
mov eax, dword ptr [ebx + 01Ch]
test eax, eax
je short loc_40c41f
mov eax, dword ptr [esi + 018h]
test eax, eax
jne short loc_40c41f
mov edx, dword ptr [esi]
mov ecx, esi
call dword ptr [edx + 01Ch]
loc_40c41f:
mov eax, dword ptr [esp + 038h]
movsx ecx, word ptr [esi + 022h]
push eax
push ecx
call near ptr _ZN10CStreaming12RequestModelEii
add esp, 8
loc_40c431:
mov eax, dword ptr [esp + 010h]
test eax, eax
jne near ptr loc_40c291
pop edi
pop esi
pop ebp
pop ebx
loc_40c441:
pop ecx
ret
loc_40c443:
lea edi, [ecx + 030h]
jmp short loc_40c3d1
loc_40c448:
lea eax, [ecx + 030h]
jmp short loc_40c3de
db 090h,090h,090h
.text ends
end
