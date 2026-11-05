.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _sub_6E52D0:near
extern fZero:byte
public _sub_6E5430
public loc_6e547d
public loc_6e5487
public loc_6e54af
public loc_6e54b3
public loc_6e550b
public loc_6e5531
public loc_6e5555
public loc_6e555f
public loc_6e5586
public loc_6e558a
public loc_6e55e7
public loc_6e55ed
public loc_6e55fb
public loc_6e560b
public loc_6e561b
public loc_6e5682
public loc_6e5686
public loc_6e570a
public loc_6e570e
public loc_6e5724
public loc_6e573a
.text segment byte public use32 'CODE'
_sub_6E5430:
sub esp, 024h
push ebx
push ebp
mov ebp, dword ptr [esp + 034h]
push esi
mov esi, dword ptr [esp + 034h]
mov eax, dword ptr [esi + 8]
mov ecx, dword ptr [esi + 0Ch]
mov dword ptr [esp + 018h], eax
mov eax, dword ptr [esp + 03Ch]
push edi
mov di, word ptr [eax]
mov dword ptr [esp + 020h], ecx
mov cx, word ptr [ebp]
cmp cx, di
jne near ptr loc_6e5531
cmp word ptr [esi], cx
jne near ptr loc_6e570e
mov ax, word ptr [eax + 2]
xor edx, edx
mov dx, word ptr [ebp + 2]
cmp dx, ax
mov ecx, edx
jl short loc_6e547d
mov ecx, eax
loc_6e547d:
cmp dx, ax
movsx ebx, cx
jle short loc_6e5487
mov eax, edx
loc_6e5487:
movsx ecx, word ptr [esi + 2]
cmp ecx, ebx
movsx eax, ax
jle near ptr loc_6e570e
cmp ecx, eax
jge near ptr loc_6e570e
movsx edx, dx
mov edi, ecx
sub edi, edx
jns short loc_6e54af
sub edx, ecx
mov dword ptr [esp + 038h], edx
jmp short loc_6e54b3
loc_6e54af:
mov dword ptr [esp + 038h], edi
loc_6e54b3:
fild dword ptr [esp + 038h]
sub eax, ebx
mov dword ptr [esp + 038h], eax
mov edx, dword ptr [esp + 040h]
fidiv dword ptr [esp + 038h]
add edx, 4
mov ecx, dword ptr [edx]
sub esp, 014h
mov eax, esp
add ebp, 4
sub esp, 010h
fstp dword ptr [esp + 020h]
mov dword ptr [eax], ecx
mov ecx, dword ptr [edx + 4]
mov dword ptr [eax + 4], ecx
mov ecx, dword ptr [edx + 8]
mov edx, dword ptr [edx + 0Ch]
mov dword ptr [eax + 8], ecx
mov ecx, dword ptr [ebp]
mov dword ptr [eax + 0Ch], edx
mov edx, dword ptr [ebp + 4]
mov eax, esp
mov dword ptr [eax], ecx
mov ecx, dword ptr [ebp + 8]
mov dword ptr [eax + 4], edx
mov edx, dword ptr [ebp + 0Ch]
mov dword ptr [eax + 8], ecx
mov dword ptr [eax + 0Ch], edx
lea eax, [esp + 048h]
push eax
loc_6e550b:
call near ptr _sub_6E52D0
mov edx, dword ptr [eax]
lea ecx, [esi + 4]
mov dword ptr [ecx], edx
mov edx, dword ptr [eax + 4]
mov dword ptr [ecx + 4], edx
mov edx, dword ptr [eax + 8]
mov dword ptr [ecx + 8], edx
mov eax, dword ptr [eax + 0Ch]
add esp, 028h
mov dword ptr [ecx + 0Ch], eax
jmp near ptr loc_6e570e
loc_6e5531:
mov dx, word ptr [ebp + 2]
mov ax, word ptr [eax + 2]
cmp dx, ax
jne near ptr loc_6e55e7
cmp word ptr [esi + 2], dx
jne near ptr loc_6e570e
cmp cx, di
mov eax, ecx
jl short loc_6e5555
mov eax, edi
loc_6e5555:
cmp cx, di
movsx ebx, ax
jle short loc_6e555f
mov edi, ecx
loc_6e555f:
movsx edx, word ptr [esi]
cmp edx, ebx
movsx eax, di
jle near ptr loc_6e570e
cmp edx, eax
jge near ptr loc_6e570e
movsx ecx, cx
mov edi, edx
sub edi, ecx
jns short loc_6e5586
sub ecx, edx
mov dword ptr [esp + 038h], ecx
jmp short loc_6e558a
loc_6e5586:
mov dword ptr [esp + 038h], edi
loc_6e558a:
fild dword ptr [esp + 038h]
sub eax, ebx
mov dword ptr [esp + 038h], eax
mov ecx, dword ptr [esp + 040h]
fidiv dword ptr [esp + 038h]
add ecx, 4
mov eax, dword ptr [ecx]
sub esp, 014h
mov edx, esp
add ebp, 4
sub esp, 010h
fstp dword ptr [esp + 020h]
mov dword ptr [edx], eax
mov eax, dword ptr [ecx + 4]
mov dword ptr [edx + 4], eax
mov eax, dword ptr [ecx + 8]
mov ecx, dword ptr [ecx + 0Ch]
mov dword ptr [edx + 8], eax
mov eax, dword ptr [ebp]
mov dword ptr [edx + 0Ch], ecx
mov ecx, dword ptr [ebp + 4]
mov edx, esp
mov dword ptr [edx], eax
mov eax, dword ptr [ebp + 8]
mov dword ptr [edx + 4], ecx
mov ecx, dword ptr [ebp + 0Ch]
mov dword ptr [edx + 8], eax
mov dword ptr [edx + 0Ch], ecx
lea edx, [esp + 048h]
push edx
jmp near ptr loc_6e550b
loc_6e55e7:
mov ebx, edx
jl short loc_6e55ed
mov ebx, eax
loc_6e55ed:
cmp dx, ax
movsx esi, bx
mov dword ptr [esp + 010h], esi
jle short loc_6e55fb
mov eax, edx
loc_6e55fb:
cmp cx, di
movsx eax, ax
mov dword ptr [esp + 014h], eax
mov eax, ecx
jl short loc_6e560b
mov eax, edi
loc_6e560b:
cmp cx, di
movsx esi, ax
mov dword ptr [esp + 018h], esi
mov eax, ecx
jg short loc_6e561b
mov eax, edi
loc_6e561b:
movsx ebp, ax
mov eax, dword ptr [esp + 038h]
movsx ebx, word ptr [eax]
cmp ebx, esi
jle near ptr loc_6e570a
cmp ebx, ebp
jge near ptr loc_6e570a
movsx eax, word ptr [eax + 2]
cmp eax, dword ptr [esp + 010h]
jle near ptr loc_6e570a
cmp eax, dword ptr [esp + 014h]
jge near ptr loc_6e570a
movsx esi, dx
movsx ecx, cx
movsx edi, di
sub eax, esi
sub edi, ecx
imul edi, eax
mov eax, dword ptr [esp + 040h]
movsx eax, word ptr [eax + 2]
mov edx, ebx
sub edx, ecx
sub eax, esi
imul eax, edx
cmp edi, eax
jne near ptr loc_6e570a
test edx, edx
jge short loc_6e5682
sub ecx, ebx
mov dword ptr [esp + 010h], ecx
jmp short loc_6e5686
loc_6e5682:
mov dword ptr [esp + 010h], edx
loc_6e5686:
mov eax, dword ptr [esp + 018h]
fild dword ptr [esp + 010h]
sub ebp, eax
mov dword ptr [esp + 018h], ebp
fidiv dword ptr [esp + 018h]
mov ecx, dword ptr [esp + 040h]
add ecx, 4
mov eax, dword ptr [ecx]
sub esp, 014h
mov edx, esp
sub esp, 010h
fstp dword ptr [esp + 020h]
mov dword ptr [edx], eax
mov eax, dword ptr [ecx + 4]
mov dword ptr [edx + 4], eax
mov eax, dword ptr [ecx + 8]
mov ecx, dword ptr [ecx + 0Ch]
mov dword ptr [edx + 8], eax
mov dword ptr [edx + 0Ch], ecx
mov edx, dword ptr [esp + 060h]
add edx, 4
mov ecx, dword ptr [edx]
mov eax, esp
mov dword ptr [eax], ecx
mov ecx, dword ptr [edx + 4]
mov dword ptr [eax + 4], ecx
mov ecx, dword ptr [edx + 8]
mov edx, dword ptr [edx + 0Ch]
mov dword ptr [eax + 8], ecx
mov dword ptr [eax + 0Ch], edx
lea eax, [esp + 048h]
push eax
call near ptr _sub_6E52D0
mov edx, dword ptr [eax]
mov ecx, dword ptr [esp + 060h]
add esp, 028h
add ecx, 4
mov dword ptr [ecx], edx
mov edx, dword ptr [eax + 4]
mov dword ptr [ecx + 4], edx
mov edx, dword ptr [eax + 8]
mov dword ptr [ecx + 8], edx
mov eax, dword ptr [eax + 0Ch]
mov dword ptr [ecx + 0Ch], eax
loc_6e570a:
mov esi, dword ptr [esp + 038h]
loc_6e570e:
fld dword ptr [esp + 01Ch]
fsub dword ptr [esi + 8]
fcom dword ptr ds:[fZero]
fnstsw ax
test ah, 5
jp short loc_6e5724
fchs
loc_6e5724:
fld dword ptr [esp + 020h]
fsub dword ptr [esi + 0Ch]
fcom dword ptr ds:[fZero]
fnstsw ax
test ah, 5
jp short loc_6e573a
fchs
loc_6e573a:
mov eax, dword ptr [esp + 044h]
fadd st(0), st(1)
pop edi
pop esi
fadd dword ptr [eax]
pop ebp
pop ebx
fstp dword ptr [eax]
fstp st(0)
add esp, 024h
ret
db 090h,090h
.text ends
end
