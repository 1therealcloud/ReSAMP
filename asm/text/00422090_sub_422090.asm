.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern CPathNode__GetCoors:near
extern fOne:byte
extern fZero:byte
extern unk_858ee4:byte
extern unk_858ee8:byte
extern unk_96f854:byte
public sub_422090
public loc_4220a6
public loc_4220ad
public loc_422219
public loc_42221b
public loc_422224
public loc_422266
public loc_422277
public loc_42228c
.text segment byte public use32 'CODE'
sub_422090:
mov eax, dword ptr [esp + 4]
sub esp, 044h
db 066h,03Dh,0FFh,0FFh ; cmp ax, 0xffff
push ebp
mov ebp, dword ptr [esp + 058h]
mov byte ptr [ebp], 0
jne short loc_4220ad
loc_4220a6:
xor al, al
pop ebp
add esp, 044h
ret
loc_4220ad:
mov ecx, dword ptr [esp + 050h]
db 066h,081h,0F9h,0FFh,0FFh ; cmp cx, 0xffff
je short loc_4220a6
mov edx, dword ptr [esp + 054h]
db 066h,081h,0FAh,0FFh,0FFh ; cmp dx, 0xffff
je short loc_4220a6
movzx eax, ax
push ebx
push edi
mov edi, dword ptr [eax*4 + unk_96f854]
test edi, edi
je near ptr loc_42221b
movzx ecx, cx
mov eax, dword ptr [ecx*4 + unk_96f854]
test eax, eax
je near ptr loc_42221b
movzx edx, dx
mov ebx, dword ptr [edx*4 + unk_96f854]
test ebx, ebx
je near ptr loc_42221b
movzx ecx, word ptr [esp + 05Ah]
imul ecx, ecx, 01Ch
push esi
lea esi, [ecx + eax*1]
lea edx, [esp + 018h]
push edx
mov ecx, esi
call near ptr CPathNode__GetCoors
movzx ecx, word ptr [esp + 05Ah]
mov eax, dword ptr [eax]
imul ecx, ecx, 01Ch
add edi, ecx
lea edx, [esp + 024h]
push edx
mov ecx, edi
mov dword ptr [esp + 068h], eax
call near ptr CPathNode__GetCoors
mov ecx, esi
fld dword ptr [esp + 064h]
fsub dword ptr [eax]
lea eax, [esp + 024h]
push eax
fstp dword ptr [esp + 05Ch]
call near ptr CPathNode__GetCoors
mov ecx, dword ptr [eax + 4]
lea edx, [esp + 030h]
mov dword ptr [esp + 064h], ecx
push edx
mov ecx, edi
call near ptr CPathNode__GetCoors
fld dword ptr [esp + 064h]
fsub dword ptr [eax + 4]
movzx eax, word ptr [esp + 062h]
imul eax, eax, 01Ch
fstp dword ptr [esp + 064h]
lea ecx, [esp + 030h]
lea edi, [eax + ebx*1]
push ecx
mov ecx, edi
call near ptr CPathNode__GetCoors
mov edx, dword ptr [eax]
lea eax, [esp + 03Ch]
push eax
mov ecx, esi
mov dword ptr [esp + 018h], edx
call near ptr CPathNode__GetCoors
fld dword ptr [esp + 014h]
lea ecx, [esp + 03Ch]
fsub dword ptr [eax]
push ecx
mov ecx, edi
fstp dword ptr [esp + 014h]
call near ptr CPathNode__GetCoors
mov edx, dword ptr [eax + 4]
lea eax, [esp + 048h]
push eax
mov ecx, esi
mov dword ptr [esp + 018h], edx
call near ptr CPathNode__GetCoors
fld dword ptr [esp + 014h]
fsub dword ptr [eax + 4]
pop esi
fstp dword ptr [esp + 010h]
fld dword ptr [esp + 060h]
fmul dword ptr [esp + 060h]
fld dword ptr [esp + 054h]
fmul dword ptr [esp + 054h]
faddp st(1), st(0)
fsqrt
fcom dword ptr ds:[fZero]
fnstsw ax
test ah, 044h
jnp short loc_422219
fdivr dword ptr ds:[fOne]
fld dword ptr [esp + 054h]
fmul st(0), st(1)
fstp dword ptr [esp + 054h]
fmul dword ptr [esp + 060h]
fld dword ptr [esp + 010h]
fmul dword ptr [esp + 010h]
fld dword ptr [esp + 0Ch]
fmul dword ptr [esp + 0Ch]
faddp st(1), st(0)
fsqrt
fcom dword ptr ds:[fZero]
fnstsw ax
test ah, 044h
jp short loc_422224
fstp st(0)
loc_422219:
fstp st(0)
loc_42221b:
pop edi
pop ebx
xor al, al
pop ebp
add esp, 044h
ret
loc_422224:
fdivr dword ptr ds:[fOne]
fld dword ptr [esp + 0Ch]
fmul st(0), st(1)
fxch st(1)
fmul dword ptr [esp + 010h]
fld dword ptr [esp + 054h]
fmul st(0), st(1)
fld st(2)
fmul st(0), st(4)
fsubp st(1), st(0)
fstp dword ptr [esp + 060h]
fmulp st(2), st(0)
fmul dword ptr [esp + 054h]
faddp st(1), st(0)
fcom dword ptr ds:[unk_858ee8]
fnstsw ax
test ah, 041h
jne short loc_422266
pop edi
fstp st(0)
pop ebx
mov al, 1
pop ebp
add esp, 044h
ret
loc_422266:
fcomp dword ptr ds:[unk_858ee4]
fnstsw ax
test ah, 5
jp short loc_422277
mov byte ptr [ebp], 1
loc_422277:
fld dword ptr [esp + 060h]
fcomp dword ptr ds:[fZero]
fnstsw ax
mov al, 4
test ah, 041h
je short loc_42228c
mov al, 2
loc_42228c:
pop edi
pop ebx
pop ebp
add esp, 044h
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
