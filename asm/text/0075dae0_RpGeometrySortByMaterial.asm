.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _RpGeometryAddMorphTarget:near
extern _RpGeometryCreate:near
extern _RpGeometryDestroy:near
extern _RpGeometryLock:near
extern _RpMorphTargetCalcBoundingSphere:near
extern _RwEngineInstance:byte
extern _SortVertsByMaterialCB:near
extern _Z16RpGeometryUnlockP10RpGeometry:near
extern __rpGeometryGetTKListFirstRegEntry:near
extern __rpMaterialListCopy:near
extern _qsort:near
public _RpGeometrySortByMaterial
public loc_75dbb6
public loc_75dbe0
public loc_75dbe4
public loc_75dbfe
public loc_75dc2b
public loc_75dc58
public loc_75dc79
public loc_75dc7a
public loc_75dc82
public loc_75dd08
public loc_75dd3d
public loc_75dd41
public loc_75dd47
public loc_75dd4b
public loc_75dd88
public loc_75dda6
public loc_75ddb8
public loc_75de07
public loc_75de19
public loc_75de3c
public loc_75de60
public loc_75de85
public loc_75de8d
public loc_75deb1
public loc_75deb9
public loc_75decf
public loc_75deef
public loc_75df26
public loc_75df71
public loc_75df8c
public loc_75dfa8
public loc_75dfc6
public loc_75dfd3
public loc_75dffe
public loc_75e015
public loc_75e022
public loc_75e06a
public loc_75e0e4
public loc_75e0ed
public loc_75e10a
public loc_75e111
public loc_75e12a
public loc_75e152
public loc_75e19b
public loc_75e19f
public loc_75e1b2
public loc_75e1c5
public loc_75e1d9
public loc_75e1ed
public loc_75e204
public loc_75e218
.text segment byte public use32 'CODE'
_RpGeometrySortByMaterial:
sub esp, 04Ch
mov ecx, dword ptr ds:[_RwEngineInstance]
push ebx
mov ebx, dword ptr [esp + 054h]
xor eax, eax
mov dword ptr [esp + 028h], eax
mov dword ptr [esp + 02Ch], eax
mov eax, dword ptr [ebx + 018h]
push ebp
push esi
push edi
mov edi, dword ptr [ebx + 8]
push 01050Dh
shl eax, 2
push eax
mov dword ptr [esp + 038h], edi
call dword ptr [ecx + 0134h]
mov edx, dword ptr [ebx + 018h]
mov dword ptr [esp + 020h], eax
mov eax, dword ptr ds:[_RwEngineInstance]
push 01050Dh
shl edx, 2
push edx
call dword ptr [eax + 0134h]
mov ecx, dword ptr [ebx + 018h]
mov edx, dword ptr ds:[_RwEngineInstance]
shl ecx, 2
push 01050Dh
push ecx
mov dword ptr [esp + 040h], eax
call dword ptr [edx + 0134h]
mov ecx, dword ptr ds:[_RwEngineInstance]
mov esi, eax
mov eax, dword ptr [ebx + 018h]
push 01050Dh
shl eax, 2
push eax
mov dword ptr [esp + 044h], esi
call dword ptr [ecx + 0134h]
mov ebp, eax
mov eax, dword ptr [ebx + 010h]
push 01050Dh
mov dword ptr [esp + 044h], ebp
lea edx, [eax + eax*2]
mov eax, dword ptr ds:[_RwEngineInstance]
shl edx, 3
push edx
call dword ptr [eax + 0134h]
mov ecx, edi
mov edi, dword ptr [esp + 040h]
and ecx, 010h
add esp, 028h
cmp ecx, 010h
mov dword ptr [esp + 014h], eax
mov dword ptr [esp + 040h], ecx
jne short loc_75dbb6
test edi, edi
je near ptr loc_75e1b2
mov ecx, dword ptr [esp + 028h]
test ecx, ecx
je near ptr loc_75e1b2
loc_75dbb6:
test esi, esi
je near ptr loc_75e1b2
test ebp, ebp
je near ptr loc_75e1b2
test eax, eax
je near ptr loc_75e1c5
mov eax, dword ptr [ebx + 010h]
xor esi, esi
test eax, eax
jle short loc_75dc2b
mov ecx, dword ptr [esp + 014h]
lea ebp, [ecx + 6]
jmp short loc_75dbe4
loc_75dbe0:
mov ebp, dword ptr [esp + 060h]
loc_75dbe4:
mov eax, dword ptr [ebx + 02Ch]
lea edx, [esi*8]
xor ecx, ecx
mov di, word ptr [eax + edx*1 + 6]
mov eax, ebp
add ebp, 018h
mov dword ptr [esp + 060h], ebp
loc_75dbfe:
mov word ptr [eax - 2], di
mov ebp, dword ptr [ebx + 02Ch]
add eax, 8
mov bp, word ptr [edx + ebp*1]
add edx, 2
mov word ptr [eax - 8], bp
mov ebp, ecx
shl ebp, 01Eh
or ebp, esi
inc ecx
mov dword ptr [eax - 0Eh], ebp
cmp ecx, 3
jl short loc_75dbfe
mov eax, dword ptr [ebx + 010h]
inc esi
cmp esi, eax
jl short loc_75dbe0
loc_75dc2b:
mov eax, dword ptr [ebx + 010h]
mov esi, dword ptr [esp + 014h]
push offset _SortVertsByMaterialCB
push 8
lea ecx, [eax + eax*2]
push ecx
push esi
call near ptr _qsort
mov eax, dword ptr [ebx + 010h]
add esp, 010h
or ebp, 0FFFFFFFFh
xor ecx, ecx
lea edi, [eax + eax*2]
test edi, edi
jle short loc_75dc82
lea eax, [esi - 2]
loc_75dc58:
test ecx, ecx
je short loc_75dc79
mov dx, word ptr [eax - 2]
mov si, word ptr [eax + 6]
cmp dx, si
jg short loc_75dc79
jl short loc_75dc79
mov dx, word ptr [eax]
mov si, word ptr [eax + 8]
cmp dx, si
ja short loc_75dc79
jae short loc_75dc7a
loc_75dc79:
inc ebp
loc_75dc7a:
inc ecx
add eax, 8
cmp ecx, edi
jl short loc_75dc58
loc_75dc82:
mov eax, dword ptr ds:[_RwEngineInstance]
lea esi, [ebp + 1]
push 01050Dh
mov dword ptr [esp + 020h], esi
lea edx, [esi + esi*1]
push edx
call dword ptr [eax + 0134h]
mov ebp, dword ptr [esp + 038h]
mov edi, eax
mov eax, dword ptr [ebx + 01Ch]
mov ecx, dword ptr [ebx + 010h]
and eax, 0FFh
add esp, 8
shl eax, 010h
or eax, ebp
push 0FFFh
push eax
push ecx
push esi
mov dword ptr [esp + 070h], edi
call near ptr _RpGeometryCreate
add esp, 0Ch
push eax
call near ptr _RpGeometryLock
add esp, 8
mov ebp, eax
test edi, edi
mov dword ptr [esp + 010h], ebp
je near ptr loc_75e152
test ebp, ebp
je near ptr loc_75e152
mov eax, dword ptr [ebx + 010h]
xor edi, edi
mov dword ptr [esp + 02Ch], 0FFFFFFFFh
lea edx, [eax + eax*2]
test edx, edx
jle near ptr loc_75dd88
mov eax, dword ptr [esp + 014h]
lea ecx, [eax - 2]
loc_75dd08:
mov eax, dword ptr [ecx + 2]
mov edx, eax
and edx, 0C0000000h
mov esi, edx
not esi
and eax, esi
shr edx, 01Eh
test edi, edi
je short loc_75dd41
mov si, word ptr [ecx - 2]
mov bp, word ptr [ecx + 6]
cmp si, bp
jg short loc_75dd3d
jl short loc_75dd3d
mov si, word ptr [ecx]
mov bp, word ptr [ecx + 8]
cmp si, bp
ja short loc_75dd3d
jae short loc_75dd47
loc_75dd3d:
mov ebp, dword ptr [esp + 010h]
loc_75dd41:
inc dword ptr [esp + 02Ch]
jmp short loc_75dd4b
loc_75dd47:
mov ebp, dword ptr [esp + 010h]
loc_75dd4b:
lea esi, [eax*8]
mov eax, dword ptr [ebp + 02Ch]
mov ebp, dword ptr [esp + 02Ch]
add eax, esi
inc edi
add ecx, 8
mov word ptr [eax + edx*2], bp
mov edx, dword ptr [ebx + 02Ch]
mov dx, word ptr [edx + esi*1 + 6]
mov word ptr [eax + 6], dx
mov edx, dword ptr [esp + 060h]
mov ax, word ptr [ecx]
mov word ptr [edx + ebp*2], ax
mov eax, dword ptr [ebx + 010h]
mov ebp, dword ptr [esp + 010h]
lea eax, [eax + eax*2]
cmp edi, eax
jl short loc_75dd08
loc_75dd88:
mov ecx, dword ptr [esp + 014h]
mov edx, dword ptr ds:[_RwEngineInstance]
push ecx
call dword ptr [edx + 0138h]
mov eax, dword ptr [ebx + 018h]
add esp, 4
xor esi, esi
dec eax
test eax, eax
jle short loc_75ddb8
loc_75dda6:
push ebp
call near ptr _RpGeometryAddMorphTarget
mov ecx, dword ptr [ebx + 018h]
add esp, 4
inc esi
dec ecx
cmp esi, ecx
jl short loc_75dda6
loc_75ddb8:
mov eax, dword ptr [ebx + 018h]
mov ecx, dword ptr [ebp + 018h]
cmp ecx, eax
je short loc_75de07
push ebp
call near ptr _RpGeometryDestroy
mov edx, dword ptr [esp + 024h]
mov eax, dword ptr ds:[_RwEngineInstance]
push edx
call dword ptr [eax + 0138h]
mov ecx, dword ptr [esp + 02Ch]
mov edx, dword ptr ds:[_RwEngineInstance]
push ecx
call dword ptr [edx + 0138h]
mov eax, dword ptr [esp + 06Ch]
mov ecx, dword ptr ds:[_RwEngineInstance]
push eax
call dword ptr [ecx + 0138h]
add esp, 010h
xor eax, eax
pop edi
pop esi
pop ebp
pop ebx
add esp, 04Ch
ret
loc_75de07:
xor edx, edx
test eax, eax
jle short loc_75de3c
mov ecx, dword ptr [esp + 020h]
mov esi, dword ptr [esp + 024h]
xor eax, eax
sub esi, ecx
loc_75de19:
mov edi, dword ptr [ebx + 05Ch]
inc edx
add ecx, 4
mov edi, dword ptr [edi + eax*1 + 014h]
add eax, 01Ch
mov dword ptr [esi + ecx*1 - 4], edi
mov edi, dword ptr [ebp + 05Ch]
mov edi, dword ptr [eax + edi*1 - 8]
mov dword ptr [ecx - 4], edi
mov edi, dword ptr [ebx + 018h]
cmp edx, edi
jl short loc_75de19
loc_75de3c:
cmp dword ptr [esp + 040h], 010h
jne short loc_75de85
mov eax, dword ptr [ebx + 018h]
xor edx, edx
test eax, eax
mov dword ptr [esp + 03Ch], 1
jle short loc_75de8d
mov ecx, dword ptr [esp + 028h]
mov esi, dword ptr [esp + 018h]
xor eax, eax
sub esi, ecx
loc_75de60:
mov edi, dword ptr [ebx + 05Ch]
inc edx
add ecx, 4
mov edi, dword ptr [edi + eax*1 + 018h]
add eax, 01Ch
mov dword ptr [esi + ecx*1 - 4], edi
mov edi, dword ptr [ebp + 05Ch]
mov edi, dword ptr [eax + edi*1 - 4]
mov dword ptr [ecx - 4], edi
mov edi, dword ptr [ebx + 018h]
cmp edx, edi
jl short loc_75de60
jmp short loc_75de8d
loc_75de85:
mov dword ptr [esp + 03Ch], 0
loc_75de8d:
mov edx, dword ptr [esp + 030h]
and edx, 8
cmp dl, 8
jne short loc_75deb1
mov eax, dword ptr [ebx + 030h]
mov ecx, dword ptr [ebp + 030h]
mov dword ptr [esp + 030h], 1
mov dword ptr [esp + 034h], eax
mov dword ptr [esp + 038h], ecx
jmp short loc_75deb9
loc_75deb1:
mov dword ptr [esp + 030h], 0
loc_75deb9:
mov eax, dword ptr [esp + 01Ch]
xor ecx, ecx
test eax, eax
mov dword ptr [esp + 014h], ecx
jle near ptr loc_75dfa8
mov dword ptr [esp + 02Ch], ecx
loc_75decf:
mov edx, dword ptr [esp + 060h]
xor eax, eax
mov ax, word ptr [edx + ecx*2]
mov edx, dword ptr [esp + 030h]
test edx, edx
je short loc_75deef
mov edx, dword ptr [esp + 034h]
mov esi, dword ptr [esp + 038h]
mov edx, dword ptr [edx + eax*4]
mov dword ptr [esi + ecx*4], edx
loc_75deef:
mov edx, dword ptr [ebx + 018h]
mov dword ptr [esp + 040h], 0
test edx, edx
jle near ptr loc_75df8c
mov esi, dword ptr [esp + 018h]
mov edx, dword ptr [esp + 024h]
lea ecx, [eax + eax*2]
mov eax, dword ptr [esp + 020h]
sub esi, eax
sub edx, eax
mov dword ptr [esp + 044h], esi
mov esi, dword ptr [esp + 028h]
shl ecx, 2
sub esi, eax
mov dword ptr [esp + 048h], esi
loc_75df26:
mov esi, dword ptr [eax + edx*1]
mov edi, dword ptr [eax]
mov ebp, dword ptr [esp + 02Ch]
add esi, ecx
add edi, ebp
mov ebp, dword ptr [esi]
mov dword ptr [edi], ebp
mov ebp, dword ptr [esi + 4]
mov dword ptr [edi + 4], ebp
mov esi, dword ptr [esi + 8]
mov dword ptr [edi + 8], esi
mov esi, dword ptr [esp + 03Ch]
test esi, esi
je short loc_75df71
mov esi, dword ptr [esp + 044h]
mov edi, dword ptr [esp + 048h]
mov ebp, dword ptr [esp + 02Ch]
mov esi, dword ptr [esi + eax*1]
mov edi, dword ptr [edi + eax*1]
add esi, ecx
add edi, ebp
mov ebp, dword ptr [esi]
mov dword ptr [edi], ebp
mov ebp, dword ptr [esi + 4]
mov dword ptr [edi + 4], ebp
mov esi, dword ptr [esi + 8]
mov dword ptr [edi + 8], esi
loc_75df71:
mov esi, dword ptr [esp + 040h]
mov edi, dword ptr [ebx + 018h]
inc esi
add eax, 4
cmp esi, edi
mov dword ptr [esp + 040h], esi
jl short loc_75df26
mov ebp, dword ptr [esp + 010h]
mov ecx, dword ptr [esp + 014h]
loc_75df8c:
mov edx, dword ptr [esp + 02Ch]
mov eax, dword ptr [esp + 01Ch]
inc ecx
add edx, 0Ch
cmp ecx, eax
mov dword ptr [esp + 014h], ecx
mov dword ptr [esp + 02Ch], edx
jl near ptr loc_75decf
loc_75dfa8:
mov eax, dword ptr [ebx + 01Ch]
mov dword ptr [esp + 014h], 0
test eax, eax
jle short loc_75e015
mov edi, ebx
lea esi, [ebp + 034h]
sub edi, ebp
mov dword ptr [esp + 040h], esi
mov dword ptr [esp + 048h], edi
loc_75dfc6:
mov edx, dword ptr [edi + esi*1]
mov ecx, dword ptr [esi]
xor eax, eax
cmp dword ptr [esp + 01Ch], eax
jle short loc_75dffe
loc_75dfd3:
mov edi, dword ptr [esp + 060h]
xor esi, esi
add ecx, 8
mov si, word ptr [edi + eax*2]
inc eax
mov edi, dword ptr [edx + esi*8]
mov dword ptr [ecx - 8], edi
mov esi, dword ptr [edx + esi*8 + 4]
mov dword ptr [ecx - 4], esi
mov esi, dword ptr [esp + 01Ch]
cmp eax, esi
jl short loc_75dfd3
mov esi, dword ptr [esp + 040h]
mov edi, dword ptr [esp + 048h]
loc_75dffe:
mov eax, dword ptr [esp + 014h]
mov ecx, dword ptr [ebx + 01Ch]
inc eax
add esi, 4
cmp eax, ecx
mov dword ptr [esp + 014h], eax
mov dword ptr [esp + 040h], esi
jl short loc_75dfc6
loc_75e015:
mov eax, dword ptr [ebp + 018h]
xor edi, edi
test eax, eax
jle short loc_75e06a
mov dword ptr [esp + 02Ch], edi
loc_75e022:
mov esi, dword ptr [ebp + 05Ch]
mov eax, dword ptr [esp + 02Ch]
add esi, eax
lea eax, [esp + 04Ch]
push eax
push esi
call near ptr _RpMorphTargetCalcBoundingSphere
mov ecx, dword ptr [esp + 054h]
add esi, 4
add esp, 8
inc edi
mov dword ptr [esi], ecx
mov edx, dword ptr [esp + 050h]
mov dword ptr [esi + 4], edx
mov eax, dword ptr [esp + 054h]
mov dword ptr [esi + 8], eax
mov ecx, dword ptr [esp + 058h]
mov dword ptr [esi + 0Ch], ecx
mov ecx, dword ptr [esp + 02Ch]
mov eax, dword ptr [ebp + 018h]
add ecx, 01Ch
cmp edi, eax
mov dword ptr [esp + 02Ch], ecx
jl short loc_75e022
loc_75e06a:
mov edx, dword ptr [esp + 020h]
mov eax, dword ptr ds:[_RwEngineInstance]
push edx
call dword ptr [eax + 0138h]
mov ecx, dword ptr [esp + 028h]
mov edx, dword ptr ds:[_RwEngineInstance]
push ecx
call dword ptr [edx + 0138h]
mov eax, dword ptr [esp + 030h]
mov ecx, dword ptr ds:[_RwEngineInstance]
push eax
call dword ptr [ecx + 0138h]
mov edx, dword ptr [esp + 024h]
mov eax, dword ptr ds:[_RwEngineInstance]
push edx
call dword ptr [eax + 0138h]
lea ecx, [ebx + 020h]
lea edx, [ebp + 020h]
push ecx
push edx
call near ptr __rpMaterialListCopy
add esp, 018h
test eax, eax
jne short loc_75e0e4
mov eax, dword ptr [esp + 060h]
mov ecx, dword ptr ds:[_RwEngineInstance]
push eax
call dword ptr [ecx + 0138h]
push ebp
call near ptr _RpGeometryDestroy
add esp, 8
xor eax, eax
pop edi
pop esi
pop ebp
pop ebx
add esp, 04Ch
ret
loc_75e0e4:
call near ptr __rpGeometryGetTKListFirstRegEntry
test eax, eax
je short loc_75e111
loc_75e0ed:
mov ecx, dword ptr [eax + 4]
test ecx, ecx
jle short loc_75e10a
mov edx, dword ptr [eax]
lea esi, [edx + ebx*1]
lea edi, [edx + ebp*1]
mov edx, ecx
shr ecx, 2
rep movsd
mov ecx, edx
and ecx, 3
rep movsb
loc_75e10a:
mov eax, dword ptr [eax + 030h]
test eax, eax
jne short loc_75e0ed
loc_75e111:
mov eax, dword ptr [esp + 064h]
test eax, eax
je short loc_75e12a
mov ecx, dword ptr [esp + 01Ch]
mov edx, dword ptr [esp + 060h]
push ecx
push edx
push ebp
push ebx
call eax
add esp, 010h
loc_75e12a:
mov eax, dword ptr [esp + 060h]
mov ecx, dword ptr ds:[_RwEngineInstance]
push eax
call dword ptr [ecx + 0138h]
push ebp
call near ptr _Z16RpGeometryUnlockP10RpGeometry
add esp, 8
test eax, eax
je short loc_75e19f
pop edi
mov eax, ebp
pop esi
pop ebp
pop ebx
add esp, 04Ch
ret
loc_75e152:
mov edx, dword ptr [esp + 014h]
mov eax, dword ptr ds:[_RwEngineInstance]
push edx
call dword ptr [eax + 0138h]
mov ecx, dword ptr [esp + 024h]
mov edx, dword ptr ds:[_RwEngineInstance]
push ecx
call dword ptr [edx + 0138h]
mov eax, dword ptr [esp + 02Ch]
mov ecx, dword ptr ds:[_RwEngineInstance]
push eax
call dword ptr [ecx + 0138h]
add esp, 0Ch
test edi, edi
je short loc_75e19b
mov edx, dword ptr ds:[_RwEngineInstance]
push edi
call dword ptr [edx + 0138h]
add esp, 4
loc_75e19b:
test ebp, ebp
je short loc_75e218
loc_75e19f:
push ebp
call near ptr _RpGeometryDestroy
add esp, 4
xor eax, eax
pop edi
pop esi
pop ebp
pop ebx
add esp, 04Ch
ret
loc_75e1b2:
test eax, eax
je short loc_75e1c5
push eax
mov eax, dword ptr ds:[_RwEngineInstance]
call dword ptr [eax + 0138h]
add esp, 4
loc_75e1c5:
test ebp, ebp
je short loc_75e1d9
mov ecx, dword ptr ds:[_RwEngineInstance]
push ebp
call dword ptr [ecx + 0138h]
add esp, 4
loc_75e1d9:
test esi, esi
je short loc_75e1ed
mov edx, dword ptr ds:[_RwEngineInstance]
push esi
call dword ptr [edx + 0138h]
add esp, 4
loc_75e1ed:
mov eax, dword ptr [esp + 028h]
test eax, eax
je short loc_75e204
push eax
mov eax, dword ptr ds:[_RwEngineInstance]
call dword ptr [eax + 0138h]
add esp, 4
loc_75e204:
test edi, edi
je short loc_75e218
mov ecx, dword ptr ds:[_RwEngineInstance]
push edi
call dword ptr [ecx + 0138h]
add esp, 4
loc_75e218:
pop edi
pop esi
pop ebp
xor eax, eax
pop ebx
add esp, 04Ch
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
