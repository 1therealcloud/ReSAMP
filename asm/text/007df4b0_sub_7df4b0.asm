.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern sub_7dff00:near
extern sub_7e77c0:near
extern sub_7e77e0:near
extern sub_7e77f0:near
extern unk_8832a8:byte
extern unk_8832aa:byte
extern unk_8832ac:byte
extern unk_8832ae:byte
extern unk_8e0254:byte
extern unk_8e0e58:byte
public sub_7df4b0
public loc_7df4e7
public loc_7df4f1
public loc_7df505
public loc_7df511
public loc_7df526
public loc_7df535
public loc_7df58f
public loc_7df6c5
public loc_7df770
public loc_7df77c
public loc_7df797
.text segment byte public use32 'CODE'
sub_7df4b0:
mov eax, dword ptr [esp + 01Ch]
push ebx
push ebp
xor edx, edx
xor ebp, ebp
push esi
cmp eax, edx
push edi
je near ptr loc_7df797
mov ecx, dword ptr ds:[unk_8e0254]
mov al, byte ptr [eax]
cmp al, byte ptr [ecx]
jne near ptr loc_7df797
cmp dword ptr [esp + 030h], 038h
jne near ptr loc_7df797
mov edi, dword ptr [esp + 014h]
cmp edi, edx
jne short loc_7df4f1
loc_7df4e7:
pop edi
pop esi
pop ebp
mov eax, 0FFFFFFFEh
pop ebx
ret
loc_7df4f1:
mov eax, dword ptr [edi + 020h]
mov dword ptr [edi + 018h], edx
cmp eax, edx
jne short loc_7df505
mov dword ptr [edi + 020h], offset sub_7e77c0
mov dword ptr [edi + 028h], edx
loc_7df505:
cmp dword ptr [edi + 024h], edx
jne short loc_7df511
mov dword ptr [edi + 024h], offset sub_7e77e0
loc_7df511:
mov ecx, dword ptr [esp + 018h]
cmp ecx, -1
jne short loc_7df526
mov dword ptr [esp + 018h], 6
mov ecx, dword ptr [esp + 018h]
loc_7df526:
mov ebx, dword ptr [esp + 020h]
cmp ebx, edx
jge short loc_7df535
mov ebp, 1
neg ebx
loc_7df535:
mov eax, dword ptr [esp + 024h]
cmp eax, 1
jl short loc_7df4e7
cmp eax, 9
jg short loc_7df4e7
cmp dword ptr [esp + 01Ch], 8
jne short loc_7df4e7
cmp ebx, 8
jl short loc_7df4e7
cmp ebx, 0Fh
jg short loc_7df4e7
cmp ecx, edx
jl short loc_7df4e7
cmp ecx, 9
jg short loc_7df4e7
mov eax, dword ptr [esp + 028h]
cmp eax, edx
jl short loc_7df4e7
cmp eax, 2
jg near ptr loc_7df4e7
mov edx, dword ptr [edi + 028h]
push 016B8h
push 1
push edx
call dword ptr [edi + 020h]
mov esi, eax
add esp, 0Ch
test esi, esi
jne short loc_7df58f
pop edi
pop esi
pop ebp
mov eax, 0FFFFFFFCh
pop ebx
ret
loc_7df58f:
mov dword ptr [edi + 01Ch], esi
mov dword ptr [esi + 018h], ebp
mov ebp, 1
mov ecx, ebx
shl ebp, cl
mov dword ptr [esi + 028h], ebx
mov ebx, dword ptr [esp + 024h]
mov dword ptr [esi], edi
push 2
lea ecx, [ebx + 7]
mov dword ptr [esi + 048h], ecx
mov dword ptr [esi + 024h], ebp
lea eax, [ebp - 1]
push ebp
mov dword ptr [esi + 02Ch], eax
mov eax, 1
shl eax, cl
add ecx, 2
mov dword ptr [esi + 044h], eax
dec eax
mov dword ptr [esi + 04Ch], eax
mov eax, 0AAAAAAABh
mul ecx
shr edx, 1
mov dword ptr [esi + 050h], edx
mov ecx, dword ptr [edi + 028h]
push ecx
call dword ptr [edi + 020h]
mov edx, dword ptr [esi + 024h]
mov dword ptr [esi + 030h], eax
mov eax, dword ptr [edi + 028h]
push 2
push edx
push eax
call dword ptr [edi + 020h]
mov ecx, dword ptr [esi + 044h]
mov dword ptr [esi + 038h], eax
mov edx, dword ptr [edi + 028h]
push 2
push ecx
push edx
call dword ptr [edi + 020h]
mov dword ptr [esi + 03Ch], eax
lea ecx, [ebx + 6]
mov eax, 1
push 4
shl eax, cl
mov dword ptr [esi + 01694h], eax
push eax
mov eax, dword ptr [edi + 028h]
push eax
call dword ptr [edi + 020h]
mov ecx, dword ptr [esi + 01694h]
xor ebp, ebp
add esp, 030h
mov dword ptr [esi + 8], eax
lea edx, [ecx*4]
mov dword ptr [esi + 0Ch], edx
mov edx, dword ptr [esi + 030h]
cmp edx, ebp
je near ptr loc_7df77c
cmp dword ptr [esi + 038h], ebp
je near ptr loc_7df77c
cmp dword ptr [esi + 03Ch], ebp
je near ptr loc_7df77c
cmp eax, ebp
je near ptr loc_7df77c
mov edx, ecx
mov byte ptr [esi + 01Dh], 8
shr edx, 1
lea edx, [eax + edx*2]
lea eax, [eax + ecx*2]
add ecx, eax
mov dword ptr [esi + 0169Ch], edx
mov edx, dword ptr [esp + 028h]
mov dword ptr [esi + 01690h], ecx
mov ecx, dword ptr [esp + 018h]
mov dword ptr [esi + 080h], edx
mov dword ptr [esi + 07Ch], ecx
mov esi, dword ptr [edi + 01Ch]
cmp esi, ebp
je near ptr loc_7df770
cmp dword ptr [edi + 020h], ebp
je near ptr loc_7df770
cmp dword ptr [edi + 024h], ebp
je near ptr loc_7df770
mov ebx, 2
mov dword ptr [edi + 014h], ebp
mov dword ptr [edi + 8], ebp
mov dword ptr [edi + 018h], ebp
mov dword ptr [edi + 02Ch], ebx
mov eax, dword ptr [esi + 8]
mov dword ptr [esi + 010h], eax
mov eax, dword ptr [esi + 018h]
cmp eax, ebp
mov dword ptr [esi + 014h], ebp
jge short loc_7df6c5
mov dword ptr [esi + 018h], ebp
loc_7df6c5:
mov ecx, dword ptr [esi + 018h]
push esi
neg ecx
sbb ecx, ecx
and ecx, 047h
add ecx, 02Ah
mov dword ptr [esi + 4], ecx
mov dword ptr [edi + 030h], 1
mov dword ptr [esi + 020h], ebp
call near ptr sub_7e77f0
mov edx, dword ptr [esi + 024h]
mov eax, dword ptr [esi + 044h]
mov ecx, dword ptr [esi + 03Ch]
add edx, edx
mov dword ptr [esi + 034h], edx
add esp, 4
mov word ptr [ecx + eax*2 - 2], bp
mov edx, dword ptr [esi + 044h]
mov edi, dword ptr [esi + 03Ch]
xor eax, eax
lea ecx, [edx + edx*1 - 2]
mov edx, ecx
shr ecx, 2
rep stosd
mov ecx, edx
xor edx, edx
and ecx, 3
rep stosb
mov eax, dword ptr [esi + 07Ch]
xor ecx, ecx
pop edi
lea eax, [eax + eax*2]
shl eax, 2
mov cx, word ptr [eax + unk_8832aa]
mov dword ptr [esi + 078h], ecx
mov dx, word ptr [eax + unk_8832a8]
xor ecx, ecx
mov dword ptr [esi + 084h], edx
mov cx, word ptr [eax + unk_8832ac]
xor edx, edx
mov dword ptr [esi + 088h], ecx
mov dx, word ptr [eax + unk_8832ae]
mov dword ptr [esi + 074h], edx
mov dword ptr [esi + 064h], ebp
mov dword ptr [esi + 054h], ebp
mov dword ptr [esi + 06Ch], ebp
mov dword ptr [esi + 070h], ebx
mov dword ptr [esi + 058h], ebx
mov dword ptr [esi + 060h], ebp
mov dword ptr [esi + 040h], ebp
mov eax, ebp
pop esi
pop ebp
pop ebx
ret
loc_7df770:
mov ebp, 0FFFFFFFEh
pop edi
mov eax, ebp
pop esi
pop ebp
pop ebx
ret
loc_7df77c:
mov eax, dword ptr ds:[unk_8e0e58]
push edi
mov dword ptr [edi + 018h], eax
call near ptr sub_7dff00
add esp, 4
mov eax, 0FFFFFFFCh
pop edi
pop esi
pop ebp
pop ebx
ret
loc_7df797:
pop edi
pop esi
pop ebp
mov eax, 0FFFFFFFAh
pop ebx
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
