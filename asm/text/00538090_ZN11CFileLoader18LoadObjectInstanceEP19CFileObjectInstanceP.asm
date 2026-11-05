.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern CColStore__Resize:near
extern CEntity__isBreakable?:near
extern CollisionFilePool__atIndex:near
extern MI_TRAINCROSSING:byte
extern _ZN10CModelInfo16ms_modelInfoPtrsE:byte
extern _ZN10CPlaceable14AllocateMatrixEv:near
extern _ZN10CPlaceable20AllocateStaticMatrixEv:near
extern _ZN12CDummyObjectC2Ev:near
extern _ZN17CAnimatedBuildingC2Ev:near
extern _ZN6CDummynwEj:near
extern _ZN7CMatrix14SetRotateZOnlyEf:near
extern _ZN7CMatrix9SetRotateERK11CQuaternion:near
extern _ZN7CObject25SetMatrixForTrainCrossingEP7CMatrixf:near
extern _ZN9CBuildingC2Ev:near
extern _ZN9CBuildingnwEj:near
extern _ZNK16CSimpleTransform12UpdateMatrixEP7CMatrix:near
extern __CIacos:near
extern _eh_handler_538090:near
extern fZero:byte
extern g_blendDistInv_:byte
extern unk_858b18:byte
extern unk_858ca0:byte
public _ZN11CFileLoader18LoadObjectInstanceEP19CFileObjectInstancePKc
public loc_5380d7
public loc_538100
public loc_538146
public loc_53817b
public loc_53819e
public loc_5381a0
public loc_5381be
public loc_5381ce
public loc_5381d5
public loc_538229
public loc_53825d
public loc_538269
public loc_53828b
public loc_5382e0
public loc_5382ed
public loc_53830d
public loc_538316
public loc_538326
public loc_538335
public loc_538344
public loc_538353
public loc_538385
public loc_5383a6
public loc_5383b7
public loc_5383d5
public loc_5383fc
public loc_538408
public loc_53840b
public loc_538428
.text segment byte public use32 'CODE'
_ZN11CFileLoader18LoadObjectInstanceEP19CFileObjectInstancePKc:
push -1
push offset _eh_handler_538090
mov eax, dword ptr fs:[0]
push eax
mov dword ptr fs:[0], esp
sub esp, 024h
push ebp
push esi
push edi
mov edi, dword ptr [esp + 040h]
mov eax, dword ptr [edi + 01Ch]
mov ebp, dword ptr [eax*4 + _ZN10CModelInfo16ms_modelInfoPtrsE]
xor esi, esi
cmp ebp, esi
mov dword ptr [esp + 0Ch], ebp
jne short loc_5380d7
pop edi
pop esi
xor eax, eax
pop ebp
mov ecx, dword ptr [esp + 024h]
mov dword ptr fs:[0], ecx
add esp, 030h
ret
loc_5380d7:
push ebx
or ebx, 0FFFFFFFFh
cmp word ptr [ebp + 010h], bx
je short loc_538146
push 038h
call near ptr _ZN6CDummynwEj
add esp, 4
mov dword ptr [esp + 044h], eax
cmp eax, esi
mov dword ptr [esp + 03Ch], esi
je short loc_538100
mov ecx, eax
call near ptr _ZN12CDummyObjectC2Ev
mov esi, eax
loc_538100:
mov eax, dword ptr [edi + 01Ch]
mov edx, dword ptr [esi]
push eax
mov ecx, esi
mov dword ptr [esp + 040h], ebx
call dword ptr [edx + 018h]
push esi
call near ptr CEntity__isBreakable?
add esp, 4
test al, al
je near ptr loc_5381d5
movsx ecx, word ptr [esi + 022h]
mov edx, dword ptr [ecx*4 + _ZN10CModelInfo16ms_modelInfoPtrsE]
xor eax, eax
mov ax, word ptr [edx + 012h]
and eax, 07800h
cmp eax, 02800h
je near ptr loc_5381d5
jmp near ptr loc_5381ce
loc_538146:
mov edx, dword ptr [ebp]
mov ecx, ebp
call dword ptr [edx + 010h]
cmp al, 5
jne short loc_53817b
test byte ptr [ebp + 013h], 1
je short loc_53817b
push 038h
call near ptr _ZN9CBuildingnwEj
add esp, 4
mov dword ptr [esp + 044h], eax
cmp eax, esi
mov dword ptr [esp + 03Ch], 1
je short loc_53819e
mov ecx, eax
call near ptr _ZN17CAnimatedBuildingC2Ev
jmp short loc_5381a0
loc_53817b:
push 038h
call near ptr _ZN9CBuildingnwEj
add esp, 4
mov dword ptr [esp + 044h], eax
cmp eax, esi
mov dword ptr [esp + 03Ch], 2
je short loc_53819e
mov ecx, eax
call near ptr _ZN9CBuildingC2Ev
jmp short loc_5381a0
loc_53819e:
xor eax, eax
loc_5381a0:
mov ecx, dword ptr [edi + 01Ch]
mov esi, eax
mov eax, dword ptr [esi]
push ecx
mov ecx, esi
mov dword ptr [esp + 040h], ebx
call dword ptr [eax + 018h]
test byte ptr [ebp + 012h], 010h
je short loc_5381be
or dword ptr [esi + 01Ch], 010000h
loc_5381be:
fld dword ptr [ebp + 018h]
fcomp dword ptr ds:[unk_858ca0]
fnstsw ax
test ah, 5
jp short loc_5381d5
loc_5381ce:
and dword ptr [esi + 01Ch], 0FFFFFF7Fh
loc_5381d5:
fld dword ptr [edi + 0Ch]
fabs
fcomp dword ptr ds:[g_blendDistInv_]
fnstsw ax
test ah, 041h
je near ptr loc_53828b
fld dword ptr [edi + 010h]
fabs
fcomp dword ptr ds:[g_blendDistInv_]
fnstsw ax
test ah, 041h
je near ptr loc_53828b
mov eax, dword ptr [edi + 020h]
test ah, 2
je short loc_538229
fld dword ptr [edi + 0Ch]
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 044h
jnp short loc_538229
fld dword ptr [edi + 010h]
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 044h
jp short loc_53828b
loc_538229:
fld dword ptr [edi + 014h]
fcomp dword ptr ds:[fZero]
fld dword ptr [edi + 018h]
fnstsw ax
test ah, 5
jp short loc_538269
call near ptr __CIacos
mov ecx, dword ptr [esi + 014h]
test ecx, ecx
db 0DCh,0C0h ; fadd st(0), st(0)
fstp dword ptr [esp + 044h]
je short loc_53825d
mov edx, dword ptr [esp + 044h]
push edx
call near ptr _ZN7CMatrix14SetRotateZOnlyEf
jmp near ptr loc_5382ed
loc_53825d:
mov eax, dword ptr [esp + 044h]
mov dword ptr [esi + 010h], eax
jmp near ptr loc_5382ed
loc_538269:
call near ptr __CIacos
mov ecx, dword ptr [esi + 014h]
test ecx, ecx
fmul dword ptr ds:[unk_858b18]
fstp dword ptr [esp + 044h]
je short loc_53825d
mov edx, dword ptr [esp + 044h]
push edx
call near ptr _ZN7CMatrix14SetRotateZOnlyEf
jmp short loc_5382ed
loc_53828b:
fld dword ptr [edi + 0Ch]
mov ecx, esi
fchs
fstp dword ptr [edi + 0Ch]
fld dword ptr [edi + 010h]
fchs
fstp dword ptr [edi + 010h]
fld dword ptr [edi + 014h]
fchs
fstp dword ptr [edi + 014h]
call near ptr _ZN10CPlaceable20AllocateStaticMatrixEv
mov eax, dword ptr [edi + 014h]
fld dword ptr [edi + 018h]
mov ecx, dword ptr [edi + 0Ch]
mov edx, dword ptr [edi + 010h]
mov dword ptr [esp + 01Ch], eax
mov eax, dword ptr [esi + 014h]
test eax, eax
fstp dword ptr [esp + 020h]
mov dword ptr [esp + 014h], ecx
mov dword ptr [esp + 018h], edx
jne short loc_5382e0
mov ecx, esi
call near ptr _ZN10CPlaceable14AllocateMatrixEv
mov ecx, dword ptr [esi + 014h]
push ecx
lea ecx, [esi + 4]
call near ptr _ZNK16CSimpleTransform12UpdateMatrixEP7CMatrix
loc_5382e0:
mov ecx, dword ptr [esi + 014h]
lea edx, [esp + 014h]
push edx
call near ptr _ZN7CMatrix9SetRotateERK11CQuaternion
loc_5382ed:
mov eax, dword ptr [esi + 014h]
fld dword ptr [edi + 8]
test eax, eax
fld dword ptr [edi + 4]
fld dword ptr [edi]
je short loc_53830d
fstp dword ptr [eax + 030h]
mov eax, dword ptr [esi + 014h]
fstp dword ptr [eax + 034h]
mov ecx, dword ptr [esi + 014h]
fstp dword ptr [ecx + 038h]
jmp short loc_538316
loc_53830d:
fstp dword ptr [esi + 4]
fstp dword ptr [esi + 8]
fstp dword ptr [esi + 0Ch]
loc_538316:
mov eax, dword ptr [edi + 020h]
test ah, 4
mov ebp, 0100000h
je short loc_538326
or dword ptr [esi + 01Ch], ebp
loc_538326:
mov eax, dword ptr [edi + 020h]
test ah, 8
je short loc_538335
or dword ptr [esi + 01Ch], 040000000h
loc_538335:
mov eax, dword ptr [edi + 020h]
test ah, 010h
je short loc_538344
or dword ptr [esi + 01Ch], 080000000h
loc_538344:
mov eax, dword ptr [edi + 020h]
test ah, 1
je short loc_538353
or dword ptr [esi + 01Ch], 020000000h
loc_538353:
mov dl, byte ptr [edi + 020h]
mov byte ptr [esi + 02Fh], dl
mov eax, dword ptr [edi + 024h]
mov dword ptr [esi + 030h], eax
movzx ecx, word ptr ds:[MI_TRAINCROSSING]
cmp dword ptr [edi + 01Ch], ecx
jne short loc_5383b7
mov eax, dword ptr [esi + 014h]
test eax, eax
jne short loc_538385
mov ecx, esi
call near ptr _ZN10CPlaceable14AllocateMatrixEv
mov edx, dword ptr [esi + 014h]
push edx
lea ecx, [esi + 4]
call near ptr _ZNK16CSimpleTransform12UpdateMatrixEP7CMatrix
loc_538385:
mov ecx, esi
call near ptr _ZN10CPlaceable20AllocateStaticMatrixEv
mov eax, dword ptr [esi + 014h]
test eax, eax
jne short loc_5383a6
mov ecx, esi
call near ptr _ZN10CPlaceable14AllocateMatrixEv
mov eax, dword ptr [esi + 014h]
push eax
lea ecx, [esi + 4]
call near ptr _ZNK16CSimpleTransform12UpdateMatrixEP7CMatrix
loc_5383a6:
mov ecx, dword ptr [esi + 014h]
push 03FACE9CCh
push ecx
call near ptr _ZN7CObject25SetMatrixForTrainCrossingEP7CMatrixf
add esp, 8
loc_5383b7:
movsx edx, word ptr [esi + 022h]
mov eax, dword ptr [edx*4 + _ZN10CModelInfo16ms_modelInfoPtrsE]
mov eax, dword ptr [eax + 014h]
test eax, eax
je short loc_538428
test byte ptr [eax + 029h], 1
jne short loc_5383d5
and dword ptr [esi + 01Ch], 0FFFFFFFEh
jmp short loc_5383fc
loc_5383d5:
mov bl, byte ptr [eax + 028h]
test bl, bl
je short loc_5383fc
mov edx, dword ptr [esi]
lea eax, [esp + 024h]
push eax
mov ecx, esi
call dword ptr [edx + 024h]
movzx ecx, bl
push eax
push ecx
call near ptr CollisionFilePool__atIndex
add esp, 4
mov ecx, eax
call near ptr CColStore__Resize
loc_5383fc:
mov eax, dword ptr [esi + 014h]
test eax, eax
je short loc_538408
add eax, 030h
jmp short loc_53840b
loc_538408:
lea eax, [esi + 4]
loc_53840b:
mov edx, dword ptr [esp + 010h]
mov ecx, dword ptr [edx + 014h]
fld dword ptr [ecx + 8]
fadd dword ptr [eax + 8]
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 5
jp short loc_538428
or dword ptr [esi + 01Ch], ebp
loc_538428:
mov ecx, dword ptr [esp + 034h]
pop ebx
pop edi
mov eax, esi
pop esi
pop ebp
mov dword ptr fs:[0], ecx
add esp, 030h
ret
db 090h,090h,090h
.text ends
end
