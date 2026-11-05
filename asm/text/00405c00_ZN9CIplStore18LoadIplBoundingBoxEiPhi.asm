.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern CColStore__Resize:near
extern _ZN10CModelInfo16ms_modelInfoPtrsE:byte
extern _ZN11CFileLoader18LoadObjectInstanceEP19CFileObjectInstancePKc:near
extern _ZN11CFileLoader18LoadObjectInstanceEPKc:near
extern _ZN9CIplStore13IncludeEntityEiP7CEntity:near
extern _ZN9CIplStore8ms_pPoolE:byte
extern _iplInstBlocks:byte
extern aBnry:byte
extern fTrainPlaneLODDistance:byte
extern strncmp:near
extern sub_536fe0:near
extern unk_8e3efc:byte
public _ZN9CIplStore18LoadIplBoundingBoxEiPhi
public loc_405c1c
public loc_405c23
public loc_405c45
public loc_405c91
public loc_405cd4
public loc_405cdb
public loc_405cfa
public loc_405d2c
public loc_405d3f
public loc_405d52
public loc_405d65
public loc_405d86
public loc_405da0
public loc_405de8
public loc_405e00
public loc_405e45
public loc_405e4c
public loc_405e6b
public loc_405e94
public loc_405eae
.text segment byte public use32 'CODE'
_ZN9CIplStore18LoadIplBoundingBoxEiPhi:
mov eax, dword ptr ds:[_ZN9CIplStore8ms_pPoolE]
mov ecx, dword ptr [eax + 4]
sub esp, 018h
push ebx
mov ebx, dword ptr [esp + 020h]
cmp byte ptr [ebx + ecx*1], 0
push esi
push edi
jns short loc_405c1c
xor ebx, ebx
jmp short loc_405c23
loc_405c1c:
mov ecx, dword ptr [eax]
imul ebx, ebx, 034h
add ebx, ecx
loc_405c23:
mov ax, word ptr [ebx + 02Ah]
xor edi, edi
db 066h,03Dh,0FFh,0FFh ; cmp ax, 0xffff
mov dword ptr [esp + 0Ch], 0
je short loc_405c45
movsx edx, ax
mov eax, dword ptr [edx*4 + _iplInstBlocks]
mov dword ptr [esp + 0Ch], eax
loc_405c45:
mov ecx, dword ptr [esp + 02Ch]
push 4
push offset aBnry
push ecx
call near ptr strncmp
add esp, 0Ch
test eax, eax
jne near ptr loc_405d86
mov ecx, dword ptr [esp + 02Ch]
mov ax, word ptr [ecx + 4]
test ax, ax
lea edi, [ecx + 4]
jle near ptr loc_405eae
mov edx, dword ptr [edi + 018h]
add edx, ecx
test ax, ax
mov dword ptr [edi + 018h], edx
mov dword ptr [esp + 010h], 0
jbe near ptr loc_405eae
push ebp
xor ebp, ebp
loc_405c91:
mov edx, dword ptr [edi + 018h]
add edx, ebp
push 0
push edx
call near ptr _ZN11CFileLoader18LoadObjectInstanceEP19CFileObjectInstancePKc
mov esi, eax
mov al, byte ptr [esp + 034h]
mov byte ptr [esi + 02Eh], al
mov eax, dword ptr [esi + 030h]
add esp, 8
cmp eax, -1
je short loc_405cd4
mov ecx, dword ptr [esp + 010h]
mov eax, dword ptr [ecx + eax*4]
mov dword ptr [esi + 030h], eax
inc byte ptr [eax + 034h]
mov eax, dword ptr ds:[unk_8e3efc]
test eax, eax
je short loc_405cdb
mov dword ptr [eax], esi
add eax, 4
mov dword ptr ds:[unk_8e3efc], eax
jmp short loc_405cdb
loc_405cd4:
mov dword ptr [esi + 030h], 0
loc_405cdb:
movsx edx, word ptr [esi + 022h]
mov eax, dword ptr [edx*4 + _ZN10CModelInfo16ms_modelInfoPtrsE]
fld dword ptr [eax + 018h]
fcomp dword ptr ds:[fTrainPlaneLODDistance]
fnstsw ax
test ah, 041h
jne short loc_405cfa
mov byte ptr [ebx + 031h], 1
loc_405cfa:
mov edx, dword ptr [esi]
mov ecx, esi
call dword ptr [edx + 8]
mov eax, dword ptr [esp + 02Ch]
push esi
push eax
call near ptr _ZN9CIplStore13IncludeEntityEiP7CEntity
mov edx, dword ptr [esi]
add esp, 8
lea eax, [esp + 018h]
push eax
mov ecx, esi
call dword ptr [edx + 024h]
mov ecx, eax
fld dword ptr [ecx]
fcomp dword ptr [ebx]
fnstsw ax
test ah, 5
jp short loc_405d2c
mov edx, dword ptr [ecx]
mov dword ptr [ebx], edx
loc_405d2c:
fld dword ptr [ecx + 8]
fcomp dword ptr [ebx + 8]
fnstsw ax
test ah, 041h
jne short loc_405d3f
mov eax, dword ptr [ecx + 8]
mov dword ptr [ebx + 8], eax
loc_405d3f:
fld dword ptr [ecx + 0Ch]
fcomp dword ptr [ebx + 0Ch]
fnstsw ax
test ah, 5
jp short loc_405d52
mov edx, dword ptr [ecx + 0Ch]
mov dword ptr [ebx + 0Ch], edx
loc_405d52:
fld dword ptr [ecx + 4]
fcomp dword ptr [ebx + 4]
fnstsw ax
test ah, 041h
jne short loc_405d65
mov eax, dword ptr [ecx + 4]
mov dword ptr [ebx + 4], eax
loc_405d65:
mov eax, dword ptr [esp + 014h]
movsx ecx, word ptr [edi]
inc eax
add ebp, 028h
cmp eax, ecx
mov dword ptr [esp + 014h], eax
jb near ptr loc_405c91
pop ebp
pop edi
pop esi
mov al, 1
pop ebx
add esp, 018h
ret
loc_405d86:
lea edx, [esp + 030h]
push edx
lea eax, [esp + 030h]
push eax
call near ptr sub_536fe0
add esp, 8
test eax, eax
je near ptr loc_405eae
loc_405da0:
mov cl, byte ptr [eax]
test cl, cl
je near ptr loc_405e94
cmp cl, 023h
je near ptr loc_405e94
test edi, edi
jne short loc_405de8
cmp cl, 069h
jne near ptr loc_405e94
cmp byte ptr [eax + 1], 06Eh
jne near ptr loc_405e94
cmp byte ptr [eax + 2], 073h
jne near ptr loc_405e94
cmp byte ptr [eax + 3], 074h
jne near ptr loc_405e94
mov edi, 1
jmp near ptr loc_405e94
loc_405de8:
cmp cl, 065h
jne short loc_405e00
cmp byte ptr [eax + 1], 06Eh
jne short loc_405e00
cmp byte ptr [eax + 2], 064h
jne short loc_405e00
xor edi, edi
jmp near ptr loc_405e94
loc_405e00:
mov ecx, edi
dec ecx
jne near ptr loc_405e94
push eax
call near ptr _ZN11CFileLoader18LoadObjectInstanceEPKc
mov cl, byte ptr [esp + 02Ch]
mov esi, eax
mov eax, dword ptr [esi + 030h]
add esp, 4
cmp eax, -1
mov byte ptr [esi + 02Eh], cl
je short loc_405e45
mov edx, dword ptr [esp + 0Ch]
mov eax, dword ptr [edx + eax*4]
mov dword ptr [esi + 030h], eax
inc byte ptr [eax + 034h]
mov eax, dword ptr ds:[unk_8e3efc]
test eax, eax
je short loc_405e4c
mov dword ptr [eax], esi
add eax, 4
mov dword ptr ds:[unk_8e3efc], eax
jmp short loc_405e4c
loc_405e45:
mov dword ptr [esi + 030h], 0
loc_405e4c:
movsx eax, word ptr [esi + 022h]
mov ecx, dword ptr [eax*4 + _ZN10CModelInfo16ms_modelInfoPtrsE]
fld dword ptr [ecx + 018h]
fcomp dword ptr ds:[fTrainPlaneLODDistance]
fnstsw ax
test ah, 041h
jne short loc_405e6b
mov byte ptr [ebx + 031h], 1
loc_405e6b:
mov edx, dword ptr [esi]
mov ecx, esi
call dword ptr [edx + 8]
mov eax, dword ptr [esp + 028h]
push esi
push eax
call near ptr _ZN9CIplStore13IncludeEntityEiP7CEntity
mov edx, dword ptr [esi]
add esp, 8
lea eax, [esp + 014h]
push eax
mov ecx, esi
call dword ptr [edx + 024h]
push eax
mov ecx, ebx
call near ptr CColStore__Resize
loc_405e94:
lea ecx, [esp + 030h]
push ecx
lea edx, [esp + 030h]
push edx
call near ptr sub_536fe0
add esp, 8
test eax, eax
jne near ptr loc_405da0
loc_405eae:
pop edi
pop esi
mov al, 1
pop ebx
add esp, 018h
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
