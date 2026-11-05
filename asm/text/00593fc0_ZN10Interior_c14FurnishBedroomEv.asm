.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN10Interior_c11PlaceObjectEhP11Furniture_cffff:near
extern _ZN10Interior_c14PlaceFurnitureEP11Furniture_ciifiiPiS2_h:near
extern _ZN10Interior_c14SetTilesStatusEiiiiih:near
extern _ZN10Interior_c15AddInteriorInfoEiffiP7CEntity:near
extern _ZN18FurnitureManager_c11GetRandomIdEiih:near
extern _ZN18FurnitureManager_c12GetFurnitureEiish:near
extern __ftol2:near
extern _rand:near
extern g_blendDist_:byte
extern g_subGroupStore:byte
extern random:near
extern sub_591c50:near
extern sub_593120:near
extern sub_593f10:near
extern unk_858628:byte
extern unk_858b14:byte
extern unk_858b34:byte
extern unk_858b8c:byte
extern unk_859ce4:byte
public _ZN10Interior_c14FurnishBedroomEv
public loc_594092
public loc_5940bd
public loc_5940e4
public loc_594104
public loc_594114
public loc_594146
public loc_5941a6
public loc_5941cb
public loc_5941f7
public loc_594219
public loc_594229
public loc_59425b
public loc_59431d
public loc_594375
public loc_5943b6
public loc_5943bf
public loc_5943ee
public loc_59441e
public loc_59442a
public loc_59442c
public loc_5944cd
public loc_59456a
public loc_594607
public loc_5946a4
public loc_594743
.text segment byte public use32 'CODE'
_ZN10Interior_c14FurnishBedroomEv:
sub esp, 020h
push ebx
push ebp
push esi
mov esi, ecx
mov eax, dword ptr [esi + 014h]
xor ecx, ecx
mov cl, byte ptr [eax + 01Fh]
push edi
mov ebx, 1
push ecx
push ebx
push 3
mov ecx, offset g_subGroupStore
call near ptr _ZN18FurnitureManager_c11GetRandomIdEiih
mov edx, dword ptr [esi + 014h]
push 0
push 7
mov byte ptr [esi + 0791h], al
movsx eax, byte ptr [edx + 5]
push 2
push 2
push 0
dec eax
push eax
mov ecx, esi
call near ptr _ZN10Interior_c14SetTilesStatusEiiiiih
push 0
push 0
push 0
push 0
lea ecx, [esp + 024h]
push ecx
lea edx, [esp + 024h]
push edx
push 0
push -1
push -1
push ebx
push 0
push -1
push 0
push 3
mov ecx, esi
call near ptr sub_593120
mov ebp, eax
mov eax, dword ptr [esp + 014h]
test eax, eax
jle near ptr loc_594146
movsx ecx, byte ptr [esi + 0791h]
push 0
push 0
push 0
push 0
push 0
push 0
push 0
dec eax
push eax
mov eax, dword ptr [esp + 030h]
push eax
push ebx
push 0
push ecx
push ebx
push 3
mov ecx, esi
call near ptr sub_593120
test eax, eax
je near ptr loc_594146
mov eax, dword ptr [esp + 010h]
cmp eax, ebx
jne short loc_594092
mov dword ptr [esp + 024h], ebx
mov ebx, dword ptr [esp + 014h]
dec ebx
mov ecx, 2
mov eax, 3
mov dword ptr [esp + 020h], ebx
mov edi, ecx
jmp near ptr loc_594114
loc_594092:
cmp eax, 3
jne short loc_5940bd
mov edx, dword ptr [esi + 014h]
movzx edx, byte ptr [edx + 2]
mov ebx, dword ptr [esp + 014h]
lea ecx, [edx - 2]
dec ebx
mov dword ptr [esp + 024h], ecx
mov eax, 4
mov dword ptr [esp + 020h], ebx
mov ecx, 2
lea edi, [edx - 3]
jmp short loc_594114
loc_5940bd:
test eax, eax
jne short loc_5940e4
mov edx, dword ptr [esi + 014h]
movzx edx, byte ptr [edx + 3]
mov edi, dword ptr [esp + 014h]
lea ecx, [edx - 2]
dec edi
mov dword ptr [esp + 020h], ecx
mov ecx, ebx
mov eax, 3
mov dword ptr [esp + 024h], edi
lea ebx, [edx - 3]
jmp short loc_594114
loc_5940e4:
cmp eax, 2
jne short loc_594104
mov edi, dword ptr [esp + 014h]
dec edi
mov dword ptr [esp + 020h], ebx
mov ecx, ebx
mov eax, 4
mov dword ptr [esp + 024h], edi
mov ebx, 2
jmp short loc_594114
loc_594104:
mov eax, dword ptr [esp + 024h]
mov ecx, dword ptr [esp + 024h]
mov edi, dword ptr [esp + 024h]
mov ebx, dword ptr [esp + 024h]
loc_594114:
fild dword ptr [esp + 020h]
push ebp
push ecx
sub esp, 8
fstp dword ptr [esp + 4]
mov ecx, esi
fild dword ptr [esp + 034h]
fstp dword ptr [esp]
push eax
call near ptr _ZN10Interior_c15AddInteriorInfoEiffiP7CEntity
push 0
push 2
push 1
push 1
push ebx
push edi
mov ecx, esi
call near ptr _ZN10Interior_c14SetTilesStatusEiiiiih
mov ebx, 1
loc_594146:
mov edx, dword ptr [esp + 014h]
mov eax, dword ptr [esp + 010h]
movsx ecx, byte ptr [esi + 0791h]
push 0
push 0
push 0
push 0
push 0
push 0
push 0
add edx, 2
push edx
push eax
push ebx
push 0
push ecx
push ebx
push 3
mov ecx, esi
call near ptr sub_593120
test eax, eax
je near ptr loc_59425b
mov eax, dword ptr [esp + 010h]
cmp eax, ebx
jne short loc_5941a6
mov dword ptr [esp + 020h], ebx
mov ebx, dword ptr [esp + 014h]
add ebx, 2
mov eax, 4
mov dword ptr [esp + 024h], ebx
xor ecx, ecx
mov edi, 2
jmp near ptr loc_594229
loc_5941a6:
cmp eax, 3
jne short loc_5941cb
mov edx, dword ptr [esi + 014h]
movzx edx, byte ptr [edx + 2]
mov ebx, dword ptr [esp + 014h]
lea ecx, [edx - 2]
add ebx, 2
mov dword ptr [esp + 020h], ecx
mov dword ptr [esp + 024h], ebx
xor ecx, ecx
lea edi, [edx - 3]
jmp short loc_594229
loc_5941cb:
test eax, eax
jne short loc_5941f7
mov edx, dword ptr [esi + 014h]
movzx edx, byte ptr [edx + 3]
mov edi, dword ptr [esp + 014h]
lea ecx, [edx - 2]
add edi, 2
mov dword ptr [esp + 024h], ecx
mov eax, 4
mov dword ptr [esp + 020h], edi
mov ecx, 3
lea ebx, [edx - 3]
jmp short loc_594229
loc_5941f7:
cmp eax, 2
jne short loc_594219
mov edi, dword ptr [esp + 014h]
mov eax, 3
add edi, 2
mov dword ptr [esp + 024h], ebx
mov dword ptr [esp + 020h], edi
mov ecx, eax
mov ebx, 2
jmp short loc_594229
loc_594219:
mov eax, dword ptr [esp + 024h]
mov ecx, dword ptr [esp + 024h]
mov edi, dword ptr [esp + 024h]
mov ebx, dword ptr [esp + 024h]
loc_594229:
fild dword ptr [esp + 024h]
push ebp
push ecx
sub esp, 8
fstp dword ptr [esp + 4]
mov ecx, esi
fild dword ptr [esp + 030h]
fstp dword ptr [esp]
push eax
call near ptr _ZN10Interior_c15AddInteriorInfoEiffiP7CEntity
push 0
push 2
push 1
push 1
push ebx
push edi
mov ecx, esi
call near ptr _ZN10Interior_c14SetTilesStatusEiiiiih
mov ebx, 1
loc_59425b:
movsx edx, byte ptr [esi + 0791h]
push 0
push 0
push 0
push 0
push 0
push 0
push 0
push -1
push -1
push ebx
push 0
push edx
push 3
push 3
mov ecx, esi
call near ptr sub_593120
movsx eax, byte ptr [esi + 0791h]
push 0
push 0
push 0
push 0
push 0
push 0
push 0
push -1
push -1
push ebx
push 0
push eax
push 2
push 3
mov ecx, esi
call near ptr sub_593120
call near ptr _rand
and eax, 0FFFFh
mov dword ptr [esp + 024h], eax
fild dword ptr [esp + 024h]
fmul dword ptr ds:[unk_858b14]
fmul dword ptr ds:[unk_858628]
call near ptr __ftol2
cmp eax, 019h
jge short loc_59431d
push 0
push 0
lea ecx, [esp + 020h]
push ecx
lea edx, [esp + 028h]
push edx
push 0
lea eax, [esp + 024h]
push eax
push 0
push -1
push -1
push ebx
push 0
push -1
push 6
push 2
mov ecx, esi
call near ptr sub_593120
test eax, eax
je near ptr loc_5943bf
mov eax, dword ptr [esp + 010h]
mov ecx, dword ptr [esp + 018h]
mov edx, dword ptr [esp + 01Ch]
push eax
push ecx
push edx
push eax
push 8
jmp near ptr loc_5943b6
loc_59431d:
cmp eax, 032h
jl short loc_594375
cmp eax, 04Bh
jge near ptr loc_5943bf
push 0
push 0
lea eax, [esp + 020h]
push eax
lea ecx, [esp + 028h]
push ecx
push 0
lea edx, [esp + 024h]
push edx
push 0
push -1
push -1
push ebx
push 0
push -1
push 6
push 2
mov ecx, esi
call near ptr sub_593120
test eax, eax
je short loc_594375
mov eax, dword ptr [esp + 010h]
mov ecx, dword ptr [esp + 018h]
mov edx, dword ptr [esp + 01Ch]
push eax
push ecx
push edx
push eax
push 8
push 2
mov ecx, esi
call near ptr sub_593f10
loc_594375:
push 0
push 0
lea eax, [esp + 020h]
push eax
lea ecx, [esp + 028h]
push ecx
push 0
lea edx, [esp + 024h]
push edx
push 0
push -1
push -1
push ebx
push 0
push -1
push 6
mov ecx, esi
push 2
call near ptr sub_593120
test eax, eax
je short loc_5943bf
mov eax, dword ptr [esp + 010h]
mov ecx, dword ptr [esp + 018h]
mov edx, dword ptr [esp + 01Ch]
push eax
push ecx
push edx
push eax
push 3
loc_5943b6:
mov ecx, esi
push 2
call near ptr sub_593f10
loc_5943bf:
mov eax, dword ptr [esi + 014h]
mov al, byte ptr [eax + 01Fh]
cmp al, 04Bh
jb short loc_5943ee
call near ptr _rand
and eax, 0FFFFh
mov dword ptr [esp + 024h], eax
fild dword ptr [esp + 024h]
fmul dword ptr ds:[unk_858b14]
fmul dword ptr ds:[g_blendDist_]
call near ptr __ftol2
jmp short loc_59442a
loc_5943ee:
cmp al, 032h
jb short loc_59441e
call near ptr _rand
and eax, 0FFFFh
mov dword ptr [esp + 024h], eax
fild dword ptr [esp + 024h]
fmul dword ptr ds:[unk_858b14]
fmul dword ptr ds:[unk_859ce4]
call near ptr __ftol2
mov edi, 014h
sub edi, eax
jmp short loc_59442c
loc_59441e:
push 064h
push 032h
call near ptr random
add esp, 8
loc_59442a:
mov edi, eax
loc_59442c:
call near ptr _rand
and eax, 0FFFFh
mov dword ptr [esp + 024h], eax
fild dword ptr [esp + 024h]
fmul dword ptr ds:[unk_858b14]
fmul dword ptr ds:[unk_858b34]
call near ptr __ftol2
cmp eax, edi
jge short loc_5944cd
lea ecx, [esp + 024h]
push ecx
lea edx, [esp + 024h]
push edx
push 2
push 2
mov ecx, esi
call near ptr sub_591c50
test al, al
je short loc_5944cd
mov eax, dword ptr [esi + 014h]
xor ecx, ecx
mov cl, byte ptr [eax + 01Fh]
push ecx
push -1
push 2
push 8
mov ecx, offset g_subGroupStore
call near ptr _ZN18FurnitureManager_c12GetFurnitureEiish
fild dword ptr [esp + 024h]
push 0
push 03D4CCCCDh
fadd dword ptr ds:[unk_858b8c]
sub esp, 8
mov ecx, esi
fstp dword ptr [esp + 4]
fild dword ptr [esp + 030h]
fadd dword ptr ds:[unk_858b8c]
fstp dword ptr [esp]
push eax
push 0
call near ptr _ZN10Interior_c11PlaceObjectEhP11Furniture_cffff
mov edx, dword ptr [esp + 024h]
mov eax, dword ptr [esp + 020h]
push 0
push 2
push 2
push 2
push edx
push eax
mov ecx, esi
call near ptr _ZN10Interior_c14SetTilesStatusEiiiiih
loc_5944cd:
call near ptr _rand
and eax, 0FFFFh
mov dword ptr [esp + 024h], eax
fild dword ptr [esp + 024h]
fmul dword ptr ds:[unk_858b14]
fmul dword ptr ds:[unk_858628]
call near ptr __ftol2
cmp eax, edi
jge short loc_59456a
lea ecx, [esp + 024h]
push ecx
lea edx, [esp + 024h]
push edx
push ebx
push ebx
mov ecx, esi
call near ptr sub_591c50
test al, al
je short loc_59456a
mov eax, dword ptr [esi + 014h]
xor ecx, ecx
mov cl, byte ptr [eax + 01Fh]
push ecx
push -1
push 5
push 8
mov ecx, offset g_subGroupStore
call near ptr _ZN18FurnitureManager_c12GetFurnitureEiish
fild dword ptr [esp + 024h]
push 0
push 03D4CCCCDh
fadd dword ptr ds:[unk_858b8c]
sub esp, 8
mov ecx, esi
fstp dword ptr [esp + 4]
fild dword ptr [esp + 030h]
fadd dword ptr ds:[unk_858b8c]
fstp dword ptr [esp]
push eax
push 0
call near ptr _ZN10Interior_c11PlaceObjectEhP11Furniture_cffff
mov edx, dword ptr [esp + 024h]
mov eax, dword ptr [esp + 020h]
push 0
push 2
push ebx
push ebx
push edx
push eax
mov ecx, esi
call near ptr _ZN10Interior_c14SetTilesStatusEiiiiih
loc_59456a:
call near ptr _rand
and eax, 0FFFFh
mov dword ptr [esp + 024h], eax
fild dword ptr [esp + 024h]
fmul dword ptr ds:[unk_858b14]
fmul dword ptr ds:[unk_858628]
call near ptr __ftol2
cmp eax, edi
jge short loc_594607
lea ecx, [esp + 024h]
push ecx
lea edx, [esp + 024h]
push edx
push ebx
push ebx
mov ecx, esi
call near ptr sub_591c50
test al, al
je short loc_594607
mov eax, dword ptr [esi + 014h]
xor ecx, ecx
mov cl, byte ptr [eax + 01Fh]
push ecx
push -1
push 4
push 8
mov ecx, offset g_subGroupStore
call near ptr _ZN18FurnitureManager_c12GetFurnitureEiish
fild dword ptr [esp + 024h]
push 0
push 03D4CCCCDh
fadd dword ptr ds:[unk_858b8c]
sub esp, 8
mov ecx, esi
fstp dword ptr [esp + 4]
fild dword ptr [esp + 030h]
fadd dword ptr ds:[unk_858b8c]
fstp dword ptr [esp]
push eax
push 0
call near ptr _ZN10Interior_c11PlaceObjectEhP11Furniture_cffff
mov edx, dword ptr [esp + 024h]
mov eax, dword ptr [esp + 020h]
push 0
push 2
push ebx
push ebx
push edx
push eax
mov ecx, esi
call near ptr _ZN10Interior_c14SetTilesStatusEiiiiih
loc_594607:
call near ptr _rand
and eax, 0FFFFh
mov dword ptr [esp + 024h], eax
fild dword ptr [esp + 024h]
fmul dword ptr ds:[unk_858b14]
fmul dword ptr ds:[unk_858628]
call near ptr __ftol2
cmp eax, edi
jge short loc_5946a4
lea ecx, [esp + 024h]
push ecx
lea edx, [esp + 024h]
push edx
push ebx
push ebx
mov ecx, esi
call near ptr sub_591c50
test al, al
je short loc_5946a4
mov eax, dword ptr [esi + 014h]
xor ecx, ecx
mov cl, byte ptr [eax + 01Fh]
push ecx
push -1
push 3
push 8
mov ecx, offset g_subGroupStore
call near ptr _ZN18FurnitureManager_c12GetFurnitureEiish
fild dword ptr [esp + 024h]
push 0
push 03D4CCCCDh
fadd dword ptr ds:[unk_858b8c]
sub esp, 8
mov ecx, esi
fstp dword ptr [esp + 4]
fild dword ptr [esp + 030h]
fadd dword ptr ds:[unk_858b8c]
fstp dword ptr [esp]
push eax
push 0
call near ptr _ZN10Interior_c11PlaceObjectEhP11Furniture_cffff
mov edx, dword ptr [esp + 024h]
mov eax, dword ptr [esp + 020h]
push 0
push 2
push ebx
push ebx
push edx
push eax
mov ecx, esi
call near ptr _ZN10Interior_c14SetTilesStatusEiiiiih
loc_5946a4:
call near ptr _rand
and eax, 0FFFFh
mov dword ptr [esp + 024h], eax
fild dword ptr [esp + 024h]
fmul dword ptr ds:[unk_858b14]
fmul dword ptr ds:[unk_858628]
call near ptr __ftol2
cmp eax, edi
jge short loc_594743
lea ecx, [esp + 024h]
push ecx
lea edx, [esp + 024h]
push edx
push 2
push 2
mov ecx, esi
call near ptr sub_591c50
test al, al
je short loc_594743
mov eax, dword ptr [esi + 014h]
xor ecx, ecx
mov cl, byte ptr [eax + 01Fh]
push ecx
push -1
push 6
push 8
mov ecx, offset g_subGroupStore
call near ptr _ZN18FurnitureManager_c12GetFurnitureEiish
fild dword ptr [esp + 024h]
push 0
push 03D4CCCCDh
fadd dword ptr ds:[unk_858b8c]
sub esp, 8
mov ecx, esi
fstp dword ptr [esp + 4]
fild dword ptr [esp + 030h]
fadd dword ptr ds:[unk_858b8c]
fstp dword ptr [esp]
push eax
push 0
call near ptr _ZN10Interior_c11PlaceObjectEhP11Furniture_cffff
mov edx, dword ptr [esp + 024h]
mov eax, dword ptr [esp + 020h]
push 0
push 2
push ebx
push ebx
push edx
push eax
mov ecx, esi
call near ptr _ZN10Interior_c14SetTilesStatusEiiiiih
loc_594743:
mov ecx, dword ptr [esi + 014h]
xor edx, edx
mov dl, byte ptr [ecx + 01Fh]
mov ecx, offset g_subGroupStore
push edx
push -1
push ebx
push 8
call near ptr _ZN18FurnitureManager_c12GetFurnitureEiish
mov ebx, dword ptr [esi + 014h]
movzx edx, byte ptr [ebx + 3]
push 0
mov edi, eax
lea eax, [esp + 02Ch]
push eax
movzx eax, byte ptr [edi + 0Dh]
mov dword ptr [esp + 02Ch], edx
lea ecx, [esp + 034h]
fild dword ptr [esp + 02Ch]
mov dword ptr [esp + 02Ch], eax
push ecx
push 0
fmul dword ptr ds:[unk_858b8c]
push 0
fild dword ptr [esp + 038h]
push 0
fmul dword ptr ds:[unk_858b8c]
fsubp st(1), st(0)
call near ptr __ftol2
movzx ecx, byte ptr [ebx + 2]
movzx edx, byte ptr [edi + 0Ch]
mov dword ptr [esp + 03Ch], ecx
push eax
fild dword ptr [esp + 040h]
mov dword ptr [esp + 040h], edx
fmul dword ptr ds:[unk_858b8c]
fild dword ptr [esp + 040h]
fmul dword ptr ds:[unk_858b8c]
fsubp st(1), st(0)
call near ptr __ftol2
push eax
push edi
mov ecx, esi
call near ptr _ZN10Interior_c14PlaceFurnitureEP11Furniture_ciifiiPiS2_h
pop edi
pop esi
pop ebp
pop ebx
add esp, 020h
ret
db 090h,090h,090h,090h,090h,090h
.text ends
end
