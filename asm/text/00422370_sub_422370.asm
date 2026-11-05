.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern CPathNode__GetCoors:near
extern fZero:byte
extern unk_96f854:byte
public sub_422370
public loc_42238f
public loc_42239a
public loc_4223b0
public loc_4223bd
public loc_422435
public loc_42247d
public loc_422480
.text segment byte public use32 'CODE'
sub_422370:
sub esp, 018h
push edi
mov edi, dword ptr [esp + 020h]
mov eax, 0FFFFh
cmp word ptr [edi + 0390h], ax
je short loc_42238f
cmp word ptr [edi + 0394h], ax
jne short loc_42239a
loc_42238f:
fld dword ptr ds:[fZero]
pop edi
add esp, 018h
ret
loc_42239a:
push ebp
mov ebp, dword ptr [edi + 0390h]
movzx eax, bp
mov ecx, dword ptr [eax*4 + unk_96f854]
test ecx, ecx
push esi
jne short loc_4223bd
loc_4223b0:
fld dword ptr ds:[fZero]
pop esi
pop ebp
pop edi
add esp, 018h
ret
loc_4223bd:
mov esi, dword ptr [edi + 0394h]
movzx ecx, si
mov eax, dword ptr [ecx*4 + unk_96f854]
test eax, eax
mov dword ptr [esp + 0Ch], esi
je short loc_4223b0
mov ecx, ebp
shr ecx, 010h
imul ecx, ecx, 01Ch
movzx eax, bp
push ebx
mov ebx, dword ptr [eax*4 + unk_96f854]
lea edx, [esp + 01Ch]
push edx
add ecx, ebx
mov dword ptr [esp + 030h], ebp
call near ptr CPathNode__GetCoors
mov ecx, dword ptr [eax + 8]
mov dword ptr [esp + 018h], ecx
mov ecx, esi
shr ecx, 010h
imul ecx, ecx, 01Ch
mov eax, esi
mov dword ptr [esp + 02Ch], eax
movzx eax, ax
lea edx, [esp + 01Ch]
push edx
add ecx, dword ptr [eax*4 + unk_96f854]
call near ptr CPathNode__GetCoors
mov esi, dword ptr [edi + 014h]
test esi, esi
mov ecx, dword ptr [eax + 8]
mov dword ptr [esp + 014h], ecx
lea ebx, [esi + 030h]
jne short loc_422435
lea ebx, [edi + 4]
loc_422435:
mov ecx, ebp
shr ecx, 010h
imul ecx, ecx, 01Ch
movzx eax, bp
lea edx, [esp + 01Ch]
push edx
add ecx, dword ptr [eax*4 + unk_96f854]
mov dword ptr [esp + 030h], ebp
call near ptr CPathNode__GetCoors
test esi, esi
fld dword ptr [eax]
fsub dword ptr [ebx]
fld dword ptr [eax + 4]
fsub dword ptr [ebx + 4]
pop ebx
fld st(0)
fmul st(0), st(1)
fld st(2)
fmul st(0), st(3)
faddp st(1), st(0)
fsqrt
fstp st(2)
fstp st(0)
fstp dword ptr [esp + 028h]
je short loc_42247d
add esi, 030h
jmp short loc_422480
loc_42247d:
lea esi, [edi + 4]
loc_422480:
mov eax, dword ptr [esp + 0Ch]
lea ecx, [esp + 018h]
push ecx
mov ecx, eax
shr ecx, 010h
imul ecx, ecx, 01Ch
movzx edx, ax
mov dword ptr [esp + 010h], eax
add ecx, dword ptr [edx*4 + unk_96f854]
call near ptr CPathNode__GetCoors
fld dword ptr [eax]
fsub dword ptr [esi]
fld dword ptr [eax + 4]
fsub dword ptr [esi + 4]
pop esi
fld st(0)
pop ebp
fmul st(0), st(1)
pop edi
fld st(2)
fmul st(0), st(3)
faddp st(1), st(0)
fsqrt
fstp st(2)
fstp st(0)
fld dword ptr [esp + 01Ch]
fmul dword ptr [esp + 4]
fld st(1)
fmul dword ptr [esp + 8]
faddp st(1), st(0)
fxch st(1)
fadd dword ptr [esp + 01Ch]
fdivp st(1), st(0)
add esp, 018h
ret
db 090h,090h,090h
.text ends
end
