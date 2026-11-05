.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _isalnum:near
extern _isdigit:near
extern _isspace:near
extern sub_77f0bb:near
extern sub_77f17e:near
extern sub_77f21d:near
extern sub_77f23d:near
extern sub_77f381:near
public sub_78028a
public loc_78029f
public loc_7802a1
public loc_7802b1
public loc_7802c3
public loc_7802ea
public loc_7802fc
public loc_7802ff
public loc_78031e
public loc_780323
public loc_780330
public loc_78033c
public loc_78034d
public loc_78034e
public loc_78038b
public loc_7803a7
public loc_7803ae
public loc_7803c7
public loc_7803cc
public loc_78041b
public loc_78045c
public loc_78045f
public loc_780467
public loc_78046a
public loc_78048b
public loc_780499
public loc_7804be
public loc_7804c2
public loc_7804c7
public loc_7804cb
public loc_7804d9
public loc_7804ee
public loc_78054f
public loc_780555
public loc_7805c6
public loc_7805e6
public loc_7805e9
public loc_7805f1
public loc_7805fc
public loc_780601
public loc_780603
public loc_780605
.text segment byte public use32 'CODE'
sub_78028a:
push ebp
mov ebp, esp
sub esp, 038h
push ebx
mov ebx, dword ptr [ebp + 010h]
test ebx, ebx
jne short loc_78029f
xor eax, eax
jmp near ptr loc_780605
loc_78029f:
push esi
push edi
loc_7802a1:
movsx eax, byte ptr [ebx]
push eax
xor esi, esi
call near ptr _isspace
test eax, eax
pop ecx
je short loc_7802c3
loc_7802b1:
inc ebx
movsx eax, byte ptr [ebx]
push eax
call near ptr _isspace
test eax, eax
pop ecx
jne short loc_7802b1
mov dword ptr [ebp + 010h], ebx
loc_7802c3:
mov al, byte ptr [ebx]
test al, al
je near ptr loc_7805fc
mov edi, dword ptr [ebp + 0Ch]
test edi, edi
je short loc_7802ff
cmp al, 02Eh
jne short loc_7802ff
inc ebx
movsx eax, byte ptr [ebx]
push eax
mov dword ptr [ebp + 010h], ebx
call near ptr _isspace
test eax, eax
pop ecx
je short loc_7802fc
loc_7802ea:
inc ebx
movsx eax, byte ptr [ebx]
push eax
call near ptr _isspace
test eax, eax
pop ecx
jne short loc_7802ea
mov dword ptr [ebp + 010h], ebx
loc_7802fc:
xor esi, esi
inc esi
loc_7802ff:
mov al, byte ptr [ebx]
cmp al, 040h
je near ptr loc_780601
test edi, edi
je short loc_78038b
test esi, esi
jne short loc_78038b
cmp al, 05Bh
jne short loc_78038b
movsx eax, byte ptr [ebx + 1]
xor edi, edi
inc esi
jmp short loc_780323
loc_78031e:
inc esi
movsx eax, byte ptr [esi + ebx*1]
loc_780323:
push eax
call near ptr _isspace
test eax, eax
pop ecx
jne short loc_78031e
jmp short loc_78033c
loc_780330:
movsx ecx, byte ptr [esi + ebx*1]
lea eax, [edi + edi*4]
lea edi, [ecx + eax*2 - 030h]
inc esi
loc_78033c:
movsx eax, byte ptr [esi + ebx*1]
push eax
call near ptr _isdigit
test eax, eax
pop ecx
jne short loc_780330
jmp short loc_78034e
loc_78034d:
inc esi
loc_78034e:
movsx eax, byte ptr [esi + ebx*1]
push eax
call near ptr _isspace
test eax, eax
pop ecx
jne short loc_78034d
add esi, ebx
cmp byte ptr [esi], 05Dh
jne near ptr loc_780601
mov eax, dword ptr [ebp + 8]
mov ecx, dword ptr [eax]
push edi
push dword ptr [ebp + 0Ch]
push eax
call dword ptr [ecx + 024h]
test eax, eax
mov dword ptr [ebp + 0Ch], eax
je near ptr loc_780601
inc esi
mov dword ptr [ebp + 010h], esi
mov ebx, esi
jmp near ptr loc_7802a1
loc_78038b:
movsx eax, al
push eax
call near ptr _isalnum
test eax, eax
pop ecx
jne short loc_7803a7
mov al, byte ptr [ebx]
cmp al, 05Fh
je short loc_7803a7
cmp al, 024h
jne near ptr loc_780601
loc_7803a7:
mov dword ptr [ebp - 0Ch], 1
loc_7803ae:
mov eax, dword ptr [ebp - 0Ch]
lea esi, [eax + ebx*1]
movsx eax, byte ptr [esi]
push eax
call near ptr _isalnum
test eax, eax
pop ecx
jne short loc_7803c7
cmp byte ptr [esi], 05Fh
jne short loc_7803cc
loc_7803c7:
inc dword ptr [ebp - 0Ch]
jmp short loc_7803ae
loc_7803cc:
test edi, edi
jne near ptr loc_7804ee
mov edx, dword ptr [ebp + 8]
lea eax, [ebp - 020h]
push eax
mov ecx, edx
call near ptr sub_77f21d
test eax, eax
jl near ptr loc_780601
mov eax, dword ptr [ebp - 020h]
mov ecx, dword ptr [eax + 0Ch]
mov eax, dword ptr [eax + 010h]
mov esi, dword ptr [edx + 8]
lea edi, [ecx + ecx*4]
lea edi, [eax + edi*4]
cmp edi, esi
mov dword ptr [ebp - 010h], esi
ja near ptr loc_780601
mov edi, dword ptr [edx + 0Ch]
xor esi, esi
and dword ptr [ebp - 8], esi
mov dword ptr [ebp - 4], edi
add edi, eax
test ecx, ecx
mov dword ptr [ebp + 0Ch], ecx
jbe short loc_78046a
loc_78041b:
mov eax, dword ptr [ebp + 0Ch]
mov ecx, dword ptr [ebp - 8]
lea esi, [eax + ecx*1]
shr esi, 1
lea eax, [esi + esi*4]
mov eax, dword ptr [edi + eax*4]
test eax, eax
je near ptr loc_780601
cmp eax, dword ptr [ebp - 010h]
jae near ptr loc_780601
mov ecx, dword ptr [ebp - 4]
push dword ptr [ebp - 0Ch]
lea ebx, [eax + ecx*1]
mov eax, dword ptr [ebp + 010h]
call near ptr sub_77f0bb
test eax, eax
je short loc_780467
jge short loc_78045c
lea eax, [esi + 1]
mov dword ptr [ebp - 8], eax
jmp short loc_78045f
loc_78045c:
mov dword ptr [ebp + 0Ch], esi
loc_78045f:
mov eax, dword ptr [ebp + 0Ch]
cmp dword ptr [ebp - 8], eax
jb short loc_78041b
loc_780467:
mov ebx, dword ptr [ebp + 010h]
loc_78046a:
mov eax, dword ptr [ebp + 0Ch]
cmp dword ptr [ebp - 8], eax
je near ptr loc_780601
lea eax, [esi + esi*4]
lea edi, [edi + eax*4]
mov ecx, dword ptr [edi]
add ecx, dword ptr [ebp - 4]
test esi, esi
je short loc_7804d9
add edi, -014h
mov dword ptr [ebp - 014h], edi
loc_78048b:
mov eax, dword ptr [edi]
add eax, dword ptr [ebp - 4]
cmp ecx, eax
je short loc_7804cb
mov dword ptr [ebp + 0Ch], eax
mov edi, ecx
loc_780499:
mov al, byte ptr [edi]
mov edx, dword ptr [ebp + 0Ch]
mov byte ptr [ebp + 013h], al
cmp al, byte ptr [edx]
jne short loc_7804c2
test al, al
je short loc_7804be
mov al, byte ptr [edi + 1]
mov byte ptr [ebp + 013h], al
cmp al, byte ptr [edx + 1]
jne short loc_7804c2
add dword ptr [ebp + 0Ch], 2
inc edi
inc edi
test al, al
jne short loc_780499
loc_7804be:
xor eax, eax
jmp short loc_7804c7
loc_7804c2:
sbb eax, eax
sbb eax, -1
loc_7804c7:
test eax, eax
jne short loc_7804d9
loc_7804cb:
mov edi, dword ptr [ebp - 014h]
dec esi
sub edi, 014h
test esi, esi
mov dword ptr [ebp - 014h], edi
jne short loc_78048b
loc_7804d9:
cmp esi, 0FFFEh
jae near ptr loc_780601
inc esi
mov dword ptr [ebp + 0Ch], esi
jmp near ptr loc_7805f1
loc_7804ee:
mov esi, dword ptr [ebp + 8]
push 0
lea eax, [ebp - 018h]
push eax
lea eax, [ebp - 024h]
push eax
push edi
mov ecx, esi
call near ptr sub_77f23d
test eax, eax
jl near ptr loc_780601
mov eax, dword ptr [ebp - 018h]
movzx ecx, word ptr [eax + 0Ah]
mov eax, dword ptr [eax + 0Ch]
mov edx, dword ptr [esi + 8]
mov dword ptr [ebp - 014h], ecx
lea ecx, [eax + ecx*8]
cmp ecx, edx
mov dword ptr [ebp - 010h], edx
ja near ptr loc_780601
mov edx, dword ptr [esi + 0Ch]
mov esi, dword ptr [ebp - 024h]
and dword ptr [ebp - 8], 0
push 5
add eax, edx
cmp dword ptr [ebp - 014h], 0
pop ecx
lea edi, [ebp - 038h]
mov dword ptr [ebp - 4], edx
mov dword ptr [ebp - 01Ch], eax
rep movsd
jbe near ptr loc_7805e9
jmp short loc_780555
loc_78054f:
mov eax, dword ptr [ebp - 01Ch]
mov edx, dword ptr [ebp - 4]
loc_780555:
mov ecx, dword ptr [ebp - 8]
shl ecx, 3
lea ebx, [ecx + eax*1]
mov esi, dword ptr [ebx]
test esi, esi
je near ptr loc_780601
cmp esi, dword ptr [ebp - 010h]
jae near ptr loc_780601
mov eax, dword ptr [ecx + eax*1 + 4]
test eax, eax
je near ptr loc_780601
lea ecx, [eax + 010h]
cmp ecx, dword ptr [ebp - 010h]
ja short loc_780601
mov ecx, dword ptr [ebp + 8]
lea edi, [eax + edx*1]
push edi
lea eax, [ebp - 038h]
push eax
mov dword ptr [ebp - 018h], edi
call near ptr sub_77f17e
mov ebx, dword ptr [ebx]
push dword ptr [ebp - 0Ch]
add ebx, dword ptr [ebp - 4]
mov esi, eax
movzx eax, word ptr [edi + 8]
imul esi, eax
mov eax, dword ptr [ebp + 010h]
call near ptr sub_77f0bb
test eax, eax
je short loc_7805c6
add word ptr [ebp - 032h], si
inc dword ptr [ebp - 8]
mov eax, dword ptr [ebp - 8]
cmp eax, dword ptr [ebp - 014h]
jb short loc_78054f
jmp short loc_7805e6
loc_7805c6:
mov ecx, dword ptr [ebp - 8]
mov eax, dword ptr [ebp - 01Ch]
mov eax, dword ptr [eax + ecx*8]
mov ecx, dword ptr [ebp + 8]
mov dword ptr [ebp - 038h], eax
push edi
lea eax, [ebp - 038h]
push eax
mov word ptr [ebp - 030h], si
call near ptr sub_77f381
mov dword ptr [ebp + 0Ch], eax
loc_7805e6:
mov ebx, dword ptr [ebp + 010h]
loc_7805e9:
mov eax, dword ptr [ebp - 8]
cmp eax, dword ptr [ebp - 014h]
je short loc_780601
loc_7805f1:
add ebx, dword ptr [ebp - 0Ch]
mov dword ptr [ebp + 010h], ebx
jmp near ptr loc_7802a1
loc_7805fc:
mov eax, dword ptr [ebp + 0Ch]
jmp short loc_780603
loc_780601:
xor eax, eax
loc_780603:
pop edi
pop esi
loc_780605:
pop ebx
leave
ret 0Ch
.text ends
end
