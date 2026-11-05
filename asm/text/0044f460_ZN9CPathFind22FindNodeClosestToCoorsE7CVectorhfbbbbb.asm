.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern __ftol2:near
extern sub_44f2c0:near
extern unk_859a8c:byte
extern unk_859a90:byte
extern unk_859a94:byte
extern unk_859a98:byte
public _ZN9CPathFind22FindNodeClosestToCoorsE7CVectorhfbbbbb
public loc_44f4ae
public loc_44f4db
public loc_44f522
public loc_44f524
public loc_44f54b
public loc_44f54d
public loc_44f579
public loc_44f57b
public loc_44f600
public loc_44f628
public loc_44f677
public loc_44f680
public loc_44f6a5
public loc_44f6f3
public loc_44f6fc
public loc_44f720
public loc_44f76a
public loc_44f779
public loc_44f77d
public loc_44f781
public loc_44f7a0
public loc_44f7ea
public loc_44f7fb
public loc_44f83c
public loc_44f850
public loc_44f8aa
.text segment byte public use32 'CODE'
_ZN9CPathFind22FindNodeClosestToCoorsE7CVectorhfbbbbb:
sub esp, 01Ch
fld dword ptr [esp + 024h]
mov eax, dword ptr [esp + 034h]
fsub dword ptr ds:[unk_859a90]
push ebx
push ebp
push esi
fmul dword ptr ds:[unk_859a8c]
push edi
mov dword ptr [esp + 018h], ecx
mov dword ptr [esp + 010h], eax
mov word ptr [esp + 014h], 0FFFFh
call near ptr __ftol2
xor ecx, ecx
test eax, eax
setle cl
mov edi, 7
dec ecx
and ecx, eax
mov esi, ecx
cmp esi, edi
mov dword ptr [esp + 020h], esi
jl short loc_44f4ae
mov dword ptr [esp + 020h], edi
mov esi, edi
loc_44f4ae:
fld dword ptr [esp + 038h]
fsub dword ptr ds:[unk_859a90]
fmul dword ptr ds:[unk_859a8c]
call near ptr __ftol2
xor edx, edx
test eax, eax
setle dl
dec edx
and edx, eax
cmp edx, edi
mov dword ptr [esp + 01Ch], edx
jl short loc_44f4db
mov dword ptr [esp + 01Ch], edi
mov edx, edi
loc_44f4db:
fild dword ptr [esp + 020h]
lea ecx, [esi + edx*8]
inc esi
mov dword ptr [esp + 028h], esi
fmul dword ptr ds:[unk_859a98]
fsub dword ptr ds:[unk_859a94]
fsubr dword ptr [esp + 034h]
fstp dword ptr [esp + 044h]
fild dword ptr [esp + 028h]
fmul dword ptr ds:[unk_859a98]
fsub dword ptr ds:[unk_859a94]
fsub dword ptr [esp + 034h]
fld dword ptr [esp + 044h]
fcomp st(1)
fnstsw ax
test ah, 5
jnp short loc_44f522
fstp dword ptr [esp + 044h]
jmp short loc_44f524
loc_44f522:
fstp st(0)
loc_44f524:
fild dword ptr [esp + 01Ch]
fmul dword ptr ds:[unk_859a98]
fsub dword ptr ds:[unk_859a94]
fsubr dword ptr [esp + 038h]
fld dword ptr [esp + 044h]
fcomp st(1)
fnstsw ax
test ah, 5
jnp short loc_44f54b
fstp dword ptr [esp + 044h]
jmp short loc_44f54d
loc_44f54b:
fstp st(0)
loc_44f54d:
inc edx
mov dword ptr [esp + 024h], edx
fild dword ptr [esp + 024h]
fmul dword ptr ds:[unk_859a98]
fsub dword ptr ds:[unk_859a94]
fsub dword ptr [esp + 038h]
fld dword ptr [esp + 044h]
fcomp st(1)
fnstsw ax
test ah, 5
jnp short loc_44f579
fstp dword ptr [esp + 044h]
jmp short loc_44f57b
loc_44f579:
fstp st(0)
loc_44f57b:
mov edx, dword ptr [esp + 058h]
mov esi, dword ptr [esp + 054h]
mov edi, dword ptr [esp + 050h]
mov ebp, dword ptr [esp + 048h]
mov ebx, dword ptr [esp + 040h]
push edx
push esi
push edi
push ebp
lea eax, [esp + 020h]
push eax
mov eax, dword ptr [esp + 048h]
push ebx
sub esp, 0Ch
mov edx, esp
mov dword ptr [edx], eax
mov eax, dword ptr [esp + 05Ch]
push ecx
mov dword ptr [edx + 4], eax
mov eax, dword ptr [esp + 064h]
lea ecx, [esp + 03Ch]
push ecx
mov ecx, dword ptr [esp + 044h]
mov dword ptr [edx + 8], eax
call near ptr sub_44f2c0
fld dword ptr [esp + 010h]
fcomp dword ptr [esp + 044h]
fnstsw ax
test ah, 041h
jne near ptr loc_44f83c
mov eax, dword ptr [esp + 01Ch]
mov edx, dword ptr [esp + 028h]
lea ecx, [eax - 1]
mov dword ptr [esp + 054h], ecx
mov ecx, dword ptr [esp + 020h]
mov dword ptr [esp + 050h], edx
mov edx, ecx
sub eax, ecx
mov dword ptr [esp + 024h], 1
mov dword ptr [esp + 048h], edx
mov dword ptr [esp + 020h], eax
nop
loc_44f600:
lea eax, [edx - 1]
test eax, eax
jl short loc_44f680
cmp eax, 8
jge short loc_44f680
mov edx, dword ptr [esp + 050h]
mov ecx, dword ptr [esp + 054h]
mov eax, dword ptr [esp + 020h]
add eax, edx
mov edx, ecx
cmp edx, eax
mov dword ptr [esp + 040h], ecx
mov dword ptr [esp + 01Ch], eax
jg short loc_44f680
loc_44f628:
test ecx, ecx
jl short loc_44f677
cmp ecx, 8
jge short loc_44f677
mov edx, dword ptr [esp + 058h]
push edx
push esi
push edi
push ebp
lea eax, [esp + 020h]
push eax
mov eax, dword ptr [esp + 048h]
push ebx
sub esp, 0Ch
mov edx, esp
mov dword ptr [edx], eax
mov eax, dword ptr [esp + 05Ch]
mov dword ptr [edx + 4], eax
mov eax, dword ptr [esp + 060h]
mov dword ptr [edx + 8], eax
mov eax, dword ptr [esp + 06Ch]
dec eax
lea ecx, [eax + ecx*8]
push ecx
mov ecx, dword ptr [esp + 040h]
lea edx, [esp + 03Ch]
push edx
call near ptr sub_44f2c0
mov ecx, dword ptr [esp + 040h]
mov eax, dword ptr [esp + 01Ch]
loc_44f677:
inc ecx
cmp ecx, eax
mov dword ptr [esp + 040h], ecx
jle short loc_44f628
loc_44f680:
mov ecx, dword ptr [esp + 050h]
test ecx, ecx
jl short loc_44f6fc
cmp ecx, 8
jge short loc_44f6fc
mov edx, dword ptr [esp + 020h]
mov eax, dword ptr [esp + 054h]
add ecx, edx
mov edx, eax
cmp edx, ecx
mov dword ptr [esp + 040h], eax
mov dword ptr [esp + 01Ch], ecx
jg short loc_44f6fc
loc_44f6a5:
test eax, eax
jl short loc_44f6f3
cmp eax, 8
jge short loc_44f6f3
mov ecx, dword ptr [esp + 058h]
push ecx
push esi
push edi
push ebp
lea edx, [esp + 020h]
push edx
mov edx, dword ptr [esp + 048h]
push ebx
sub esp, 0Ch
mov ecx, esp
mov dword ptr [ecx], edx
mov edx, dword ptr [esp + 05Ch]
mov dword ptr [ecx + 4], edx
mov edx, dword ptr [esp + 060h]
mov dword ptr [ecx + 8], edx
mov ecx, dword ptr [esp + 074h]
lea edx, [ecx + eax*8]
mov ecx, dword ptr [esp + 03Ch]
push edx
lea eax, [esp + 03Ch]
push eax
call near ptr sub_44f2c0
mov eax, dword ptr [esp + 040h]
mov ecx, dword ptr [esp + 01Ch]
loc_44f6f3:
inc eax
cmp eax, ecx
mov dword ptr [esp + 040h], eax
jle short loc_44f6a5
loc_44f6fc:
mov eax, dword ptr [esp + 054h]
test eax, eax
jl short loc_44f779
cmp eax, 8
jge short loc_44f779
mov edx, dword ptr [esp + 048h]
mov ecx, dword ptr [esp + 050h]
cmp edx, ecx
mov eax, edx
mov dword ptr [esp + 040h], eax
jge short loc_44f781
jmp short loc_44f720
db 08Dh,049h,00h ; lea ecx, [ecx]
loc_44f720:
test eax, eax
jl short loc_44f76a
cmp eax, 8
jge short loc_44f76a
mov ecx, dword ptr [esp + 058h]
push ecx
push esi
push edi
push ebp
lea edx, [esp + 020h]
push edx
mov edx, dword ptr [esp + 048h]
push ebx
sub esp, 0Ch
mov ecx, esp
mov dword ptr [ecx], edx
mov edx, dword ptr [esp + 05Ch]
mov dword ptr [ecx + 4], edx
mov edx, dword ptr [esp + 060h]
mov dword ptr [ecx + 8], edx
mov ecx, dword ptr [esp + 078h]
lea edx, [eax + ecx*8]
mov ecx, dword ptr [esp + 03Ch]
push edx
lea eax, [esp + 03Ch]
push eax
call near ptr sub_44f2c0
mov eax, dword ptr [esp + 040h]
loc_44f76a:
mov ecx, dword ptr [esp + 050h]
inc eax
cmp eax, ecx
mov dword ptr [esp + 040h], eax
jl short loc_44f720
jmp short loc_44f77d
loc_44f779:
mov ecx, dword ptr [esp + 050h]
loc_44f77d:
mov edx, dword ptr [esp + 048h]
loc_44f781:
mov eax, dword ptr [esp + 020h]
add eax, ecx
test eax, eax
mov dword ptr [esp + 01Ch], eax
jl short loc_44f7fb
cmp eax, 8
jge short loc_44f7fb
cmp edx, ecx
mov eax, edx
mov dword ptr [esp + 040h], eax
jge short loc_44f7fb
mov edi, edi
loc_44f7a0:
test eax, eax
jl short loc_44f7ea
cmp eax, 8
jge short loc_44f7ea
mov ecx, dword ptr [esp + 058h]
push ecx
push esi
push edi
push ebp
lea edx, [esp + 020h]
push edx
mov edx, dword ptr [esp + 048h]
push ebx
sub esp, 0Ch
mov ecx, esp
mov dword ptr [ecx], edx
mov edx, dword ptr [esp + 05Ch]
mov dword ptr [ecx + 4], edx
mov edx, dword ptr [esp + 060h]
mov dword ptr [ecx + 8], edx
mov ecx, dword ptr [esp + 040h]
lea edx, [eax + ecx*8]
mov ecx, dword ptr [esp + 03Ch]
push edx
lea eax, [esp + 03Ch]
push eax
call near ptr sub_44f2c0
mov eax, dword ptr [esp + 040h]
loc_44f7ea:
mov ecx, dword ptr [esp + 050h]
inc eax
cmp eax, ecx
mov dword ptr [esp + 040h], eax
jl short loc_44f7a0
mov edx, dword ptr [esp + 048h]
loc_44f7fb:
fld dword ptr [esp + 044h]
fadd dword ptr ds:[unk_859a98]
fstp dword ptr [esp + 044h]
fld dword ptr [esp + 010h]
fcomp dword ptr [esp + 044h]
fnstsw ax
test ah, 5
jnp short loc_44f83c
inc dword ptr [esp + 024h]
mov eax, dword ptr [esp + 054h]
dec eax
dec edx
mov dword ptr [esp + 054h], eax
mov eax, dword ptr [esp + 024h]
inc ecx
cmp eax, 5
mov dword ptr [esp + 048h], edx
mov dword ptr [esp + 050h], ecx
jl near ptr loc_44f600
loc_44f83c:
mov al, byte ptr [esp + 058h]
test al, al
jne short loc_44f8aa
mov dword ptr [esp + 058h], 040h
db 08Dh,064h,024h,00h ; lea esp, [esp]
loc_44f850:
mov eax, dword ptr [esp + 034h]
push 0
push esi
push edi
push ebp
lea ecx, [esp + 020h]
push ecx
mov ecx, dword ptr [esp + 04Ch]
push ebx
sub esp, 0Ch
mov edx, esp
mov dword ptr [edx], eax
mov eax, dword ptr [esp + 060h]
mov dword ptr [edx + 4], ecx
mov ecx, dword ptr [esp + 07Ch]
mov dword ptr [edx + 8], eax
push ecx
mov ecx, dword ptr [esp + 040h]
lea edx, [esp + 03Ch]
push edx
call near ptr sub_44f2c0
mov eax, dword ptr [esp + 058h]
inc eax
db 066h,03Dh,048h,00h ; cmp ax, 0x48
mov dword ptr [esp + 058h], eax
jb short loc_44f850
mov eax, dword ptr [esp + 030h]
mov ecx, dword ptr [esp + 014h]
mov dword ptr [eax], ecx
pop edi
pop esi
pop ebp
pop ebx
add esp, 01Ch
ret 02Ch
loc_44f8aa:
mov eax, dword ptr [esp + 030h]
mov edx, dword ptr [esp + 014h]
pop edi
pop esi
pop ebp
mov dword ptr [eax], edx
pop ebx
add esp, 01Ch
ret 02Ch
db 090h,090h
.text ends
end
