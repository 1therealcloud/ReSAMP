.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN11CFileLoader16LoadCarGeneratorEP17CFileCarGeneratori:near
extern _ZN11CFileLoader18LoadObjectInstanceEP19CFileObjectInstancePKc:near
extern _ZN11CFileLoader18LoadObjectInstanceEPKc:near
extern _ZN13CQuadTreeNode7AddItemEPvRK5CRect:near
extern _ZN9CColAccel9setIplDefEi6IplDef:near
extern _ZN9CIplStore12ms_pQuadTreeE:byte
extern _ZN9CIplStore13IncludeEntityEiP7CEntity:near
extern _ZN9CIplStore18LoadIplBoundingBoxEiPhi:near
extern _ZN9CIplStore8ms_pPoolE:byte
extern _iplInstBlocks:byte
extern aBnry:byte
extern strncmp:near
extern sub_536fe0:near
extern unk_858a48:byte
extern unk_858a4c:byte
public _ZN9CIplStore7LoadIplEiPhi
public loc_4060a2
public loc_4060b1
public loc_4060cf
public loc_406122
public loc_40614c
public loc_406177
public loc_406185
public loc_4061a3
public loc_4061e0
public loc_406210
public loc_406217
public loc_40623b
public loc_40623f
public loc_406260
public loc_40628c
public loc_4062a6
public loc_4062d7
public loc_4062ec
public loc_406316
public loc_40631d
public loc_40632e
public loc_406348
.text segment byte public use32 'CODE'
_ZN9CIplStore7LoadIplEiPhi:
mov ecx, dword ptr ds:[_ZN9CIplStore8ms_pPoolE]
mov eax, dword ptr [ecx + 4]
sub esp, 8
push ebx
mov ebx, dword ptr [esp + 010h]
cmp byte ptr [ebx + eax*1], 0
push ebp
push esi
push edi
jns short loc_4060a2
xor ebp, ebp
mov dword ptr [esp + 010h], ebp
jmp short loc_4060b1
loc_4060a2:
mov edx, dword ptr [ecx]
mov eax, ebx
imul eax, eax, 034h
add eax, edx
mov dword ptr [esp + 010h], eax
mov ebp, eax
loc_4060b1:
fld dword ptr [ebp]
fcomp dword ptr [ebp + 8]
fnstsw ax
test ah, 041h
je short loc_4060cf
fld dword ptr [ebp + 0Ch]
fcomp dword ptr [ebp + 4]
fnstsw ax
test ah, 041h
jne near ptr loc_406185
loc_4060cf:
mov ecx, dword ptr [esp + 024h]
mov edx, dword ptr [esp + 020h]
push ecx
push edx
push ebx
call near ptr _ZN9CIplStore18LoadIplBoundingBoxEiPhi
mov bl, al
add esp, 0Ch
test bl, bl
je near ptr loc_406177
mov al, byte ptr [ebp + 031h]
fld dword ptr [ebp]
test al, al
je short loc_406122
fsub dword ptr ds:[unk_858a4c]
fstp dword ptr [ebp]
fld dword ptr [ebp + 8]
fadd dword ptr ds:[unk_858a4c]
fstp dword ptr [ebp + 8]
fld dword ptr [ebp + 0Ch]
fsub dword ptr ds:[unk_858a4c]
fstp dword ptr [ebp + 0Ch]
fld dword ptr [ebp + 4]
fadd dword ptr ds:[unk_858a4c]
jmp short loc_40614c
loc_406122:
fsub dword ptr ds:[unk_858a48]
fstp dword ptr [ebp]
fld dword ptr [ebp + 8]
fadd dword ptr ds:[unk_858a48]
fstp dword ptr [ebp + 8]
fld dword ptr [ebp + 0Ch]
fsub dword ptr ds:[unk_858a48]
fstp dword ptr [ebp + 0Ch]
fld dword ptr [ebp + 4]
fadd dword ptr ds:[unk_858a48]
loc_40614c:
mov eax, dword ptr [esp + 01Ch]
fstp dword ptr [ebp + 4]
sub esp, 034h
mov edi, esp
mov ecx, 0Dh
mov esi, ebp
push eax
rep movsd
call near ptr _ZN9CColAccel9setIplDefEi6IplDef
mov ecx, dword ptr ds:[_ZN9CIplStore12ms_pQuadTreeE]
add esp, 038h
push ebp
push ebp
call near ptr _ZN13CQuadTreeNode7AddItemEPvRK5CRect
loc_406177:
mov al, bl
mov byte ptr [ebp + 02Dh], 1
pop edi
pop esi
pop ebp
pop ebx
add esp, 8
ret
loc_406185:
mov ax, word ptr [ebp + 02Ah]
xor edi, edi
db 066h,03Dh,0FFh,0FFh ; cmp ax, 0xffff
mov dword ptr [esp + 014h], edi
je short loc_4061a3
movsx ecx, ax
mov edx, dword ptr [ecx*4 + _iplInstBlocks]
mov dword ptr [esp + 014h], edx
loc_4061a3:
mov eax, dword ptr [esp + 020h]
push 4
push offset aBnry
push eax
call near ptr strncmp
add esp, 0Ch
test eax, eax
jne near ptr loc_40628c
mov ecx, dword ptr [esp + 020h]
mov ax, word ptr [ecx + 4]
test ax, ax
lea edi, [ecx + 4]
jle short loc_40623f
mov edx, dword ptr [edi + 018h]
add edx, ecx
xor ebx, ebx
test ax, ax
mov dword ptr [edi + 018h], edx
jbe short loc_40623b
xor ebp, ebp
loc_4061e0:
mov ecx, dword ptr [edi + 018h]
add ecx, ebp
push 0
push ecx
call near ptr _ZN11CFileLoader18LoadObjectInstanceEP19CFileObjectInstancePKc
mov dl, byte ptr [esp + 024h]
mov esi, eax
mov eax, dword ptr [esi + 030h]
add esp, 8
cmp eax, -1
mov byte ptr [esi + 02Eh], dl
je short loc_406210
mov ecx, dword ptr [esp + 014h]
mov eax, dword ptr [ecx + eax*4]
mov dword ptr [esi + 030h], eax
inc byte ptr [eax + 034h]
jmp short loc_406217
loc_406210:
mov dword ptr [esi + 030h], 0
loc_406217:
mov edx, dword ptr [esi]
mov ecx, esi
call dword ptr [edx + 8]
mov eax, dword ptr [esp + 01Ch]
push esi
push eax
call near ptr _ZN9CIplStore13IncludeEntityEiP7CEntity
movsx ecx, word ptr [edi]
add esp, 8
inc ebx
add ebp, 028h
cmp ebx, ecx
jb short loc_4061e0
mov ebp, dword ptr [esp + 010h]
loc_40623b:
mov ebx, dword ptr [esp + 01Ch]
loc_40623f:
mov ax, word ptr [edi + 010h]
test ax, ax
jle near ptr loc_406348
mov edx, dword ptr [esp + 020h]
add dword ptr [edi + 038h], edx
xor esi, esi
test ax, ax
jbe near ptr loc_406348
xor ebp, ebp
loc_406260:
mov eax, dword ptr [edi + 038h]
add eax, ebp
push ebx
push eax
call near ptr _ZN11CFileLoader16LoadCarGeneratorEP17CFileCarGeneratori
movsx ecx, word ptr [edi + 010h]
add esp, 8
inc esi
add ebp, 030h
cmp esi, ecx
jb short loc_406260
mov ebp, dword ptr [esp + 010h]
mov al, 1
mov byte ptr [ebp + 02Dh], al
pop edi
pop esi
pop ebp
pop ebx
add esp, 8
ret
loc_40628c:
lea edx, [esp + 024h]
push edx
lea eax, [esp + 024h]
push eax
call near ptr sub_536fe0
add esp, 8
test eax, eax
je near ptr loc_406348
loc_4062a6:
mov cl, byte ptr [eax]
test cl, cl
je near ptr loc_40632e
cmp cl, 023h
je short loc_40632e
test edi, edi
jne short loc_4062d7
cmp cl, 069h
jne short loc_40632e
cmp byte ptr [eax + 1], 06Eh
jne short loc_40632e
cmp byte ptr [eax + 2], 073h
jne short loc_40632e
cmp byte ptr [eax + 3], 074h
jne short loc_40632e
mov edi, 1
jmp short loc_40632e
loc_4062d7:
cmp cl, 065h
jne short loc_4062ec
cmp byte ptr [eax + 1], 06Eh
jne short loc_4062ec
cmp byte ptr [eax + 2], 064h
jne short loc_4062ec
xor edi, edi
jmp short loc_40632e
loc_4062ec:
mov ecx, edi
dec ecx
jne short loc_40632e
push eax
call near ptr _ZN11CFileLoader18LoadObjectInstanceEPKc
mov esi, eax
mov eax, dword ptr [esi + 030h]
add esp, 4
cmp eax, -1
mov byte ptr [esi + 02Eh], bl
je short loc_406316
mov ecx, dword ptr [esp + 014h]
mov eax, dword ptr [ecx + eax*4]
mov dword ptr [esi + 030h], eax
inc byte ptr [eax + 034h]
jmp short loc_40631d
loc_406316:
mov dword ptr [esi + 030h], 0
loc_40631d:
mov edx, dword ptr [esi]
mov ecx, esi
call dword ptr [edx + 8]
push esi
push ebx
call near ptr _ZN9CIplStore13IncludeEntityEiP7CEntity
add esp, 8
loc_40632e:
lea eax, [esp + 024h]
push eax
lea ecx, [esp + 024h]
push ecx
call near ptr sub_536fe0
add esp, 8
test eax, eax
jne near ptr loc_4062a6
loc_406348:
pop edi
mov al, 1
pop esi
mov byte ptr [ebp + 02Dh], al
pop ebp
pop ebx
add esp, 8
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
