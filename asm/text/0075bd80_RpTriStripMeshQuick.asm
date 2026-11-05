.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern __rpTriStripEdgeFindNext:near
public _RpTriStripMeshQuick
public loc_75bdd4
public loc_75bde5
public loc_75bdf2
public loc_75bdfd
public loc_75bdfe
public loc_75be04
public loc_75be28
public loc_75be30
public loc_75be51
public loc_75be6f
public loc_75be89
public loc_75be8d
public loc_75bea0
public loc_75bea9
public loc_75bead
public loc_75bee0
public loc_75bee2
public loc_75bef0
public loc_75bef2
public loc_75bef6
public loc_75befa
public loc_75bf08
public loc_75bf4a
public loc_75bf6a
public loc_75bf6e
public loc_75bfbe
public loc_75bfc0
public loc_75bfea
public loc_75bfec
public loc_75bff4
public loc_75c00e
public loc_75c025
public loc_75c02f
public loc_75c03f
public loc_75c041
public loc_75c045
public loc_75c05f
public loc_75c071
public loc_75c07b
public loc_75c08b
public loc_75c08d
public loc_75c093
public loc_75c0a6
public loc_75c0ba
public loc_75c0f4
public loc_75c107
public loc_75c119
public loc_75c11a
public loc_75c120
public loc_75c135
public loc_75c148
public loc_75c15a
public loc_75c15b
public loc_75c161
public loc_75c171
public loc_75c185
public loc_75c197
public loc_75c198
public loc_75c19e
public loc_75c1b7
public loc_75c1ca
public loc_75c1dc
public loc_75c1dd
public loc_75c1e3
public loc_75c1e7
public loc_75c221
public loc_75c233
public loc_75c244
public loc_75c25b
public loc_75c25d
public loc_75c266
public loc_75c26d
.text segment byte public use32 'CODE'
_RpTriStripMeshQuick:
sub esp, 038h
lea eax, [esp + 018h]
lea edx, [esp + 020h]
mov dword ptr [esp + 018h], eax
mov dword ptr [esp + 020h], edx
lea eax, [esp + 020h]
lea edx, [esp + 028h]
mov dword ptr [esp + 024h], eax
mov dword ptr [esp + 02Ch], edx
mov edx, dword ptr [esp + 03Ch]
lea eax, [esp + 030h]
lea ecx, [esp + 018h]
mov dword ptr [esp + 030h], eax
push ebx
mov dword ptr [esp + 020h], ecx
lea eax, [edx + 0Ch]
push ebp
lea ecx, [esp + 030h]
push esi
mov esi, dword ptr [eax]
mov dword ptr [esp + 034h], ecx
lea ecx, [esp + 03Ch]
cmp esi, eax
push edi
mov dword ptr [esp + 044h], ecx
je short loc_75be28
loc_75bdd4:
mov eax, dword ptr [esi + 010h]
lea edx, [esi - 8]
xor ebp, ebp
test eax, eax
jbe short loc_75be04
lea edi, [edx + 01Ch]
mov ebx, eax
loc_75bde5:
mov eax, dword ptr [edi]
mov ecx, dword ptr [eax + 010h]
test ecx, ecx
je short loc_75bdf2
cmp edx, ecx
jne short loc_75bdfd
loc_75bdf2:
mov eax, dword ptr [eax + 014h]
test eax, eax
je short loc_75bdfe
cmp edx, eax
je short loc_75bdfe
loc_75bdfd:
inc ebp
loc_75bdfe:
add edi, 4
dec ebx
jne short loc_75bde5
loc_75be04:
mov edi, dword ptr [esp + ebp*8 + 028h]
lea eax, [esp + ebp*8 + 028h]
lea ecx, [edx + 010h]
mov dword ptr [edx + 014h], eax
mov dword ptr [ecx], edi
mov edx, dword ptr [eax]
mov dword ptr [edx + 4], ecx
mov dword ptr [eax], ecx
mov eax, dword ptr [esp + 04Ch]
mov esi, dword ptr [esi]
add eax, 0Ch
cmp esi, eax
jne short loc_75bdd4
loc_75be28:
xor esi, esi
xor ecx, ecx
mov dword ptr [esp + 010h], esi
loc_75be30:
mov eax, dword ptr [esp + ecx*8 + 028h]
lea edx, [esp + ecx*8 + 028h]
cmp eax, edx
je near ptr loc_75c26d
mov dword ptr [esp + 01Ch], esi
mov dword ptr [esp + 018h], esi
lea ebp, [eax - 010h]
mov dword ptr [esp + 014h], esi
mov ecx, esi
loc_75be51:
mov eax, ecx
xor edx, edx
mov esi, 3
mov ebx, 1
div esi
mov edi, dword ptr [ebp + edx*4 + 01Ch]
mov esi, dword ptr [edi + 010h]
cmp ebp, esi
jne short loc_75be6f
mov esi, dword ptr [edi + 014h]
loc_75be6f:
test esi, esi
je near ptr loc_75befa
mov eax, dword ptr [esi + 010h]
test eax, eax
je short loc_75befa
cmp ecx, 3
jae short loc_75be89
mov dx, word ptr [edi + 018h]
jmp short loc_75be8d
loc_75be89:
mov dx, word ptr [edi + 01Ah]
loc_75be8d:
mov eax, dword ptr [esp + 010h]
inc eax
mov dword ptr [esp + 010h], eax
jne short loc_75bea0
mov dword ptr [esp + 010h], 1
loc_75bea0:
mov eax, dword ptr [esp + 010h]
mov dword ptr [ebp + 030h], eax
jmp short loc_75bead
loc_75bea9:
mov ecx, dword ptr [esp + 014h]
loc_75bead:
mov eax, dword ptr [esp + 010h]
cmp eax, dword ptr [esi + 030h]
je short loc_75befa
push eax
push edx
push esi
push edi
mov dword ptr [esi + 030h], eax
inc ebx
call near ptr __rpTriStripEdgeFindNext
add esp, 010h
test eax, eax
je short loc_75bef6
mov cx, word ptr [edi + 018h]
cmp cx, word ptr [eax + 018h]
je short loc_75bee0
cmp cx, word ptr [eax + 01Ah]
je short loc_75bee0
mov dx, word ptr [edi + 01Ah]
jmp short loc_75bee2
loc_75bee0:
mov edx, ecx
loc_75bee2:
mov ecx, dword ptr [eax + 010h]
mov edi, eax
cmp esi, ecx
jne short loc_75bef0
mov esi, dword ptr [eax + 014h]
jmp short loc_75bef2
loc_75bef0:
mov esi, ecx
loc_75bef2:
test esi, esi
jne short loc_75bea9
loc_75bef6:
mov ecx, dword ptr [esp + 014h]
loc_75befa:
cmp ebx, dword ptr [esp + 01Ch]
jbe short loc_75bf08
mov dword ptr [esp + 018h], ecx
mov dword ptr [esp + 01Ch], ebx
loc_75bf08:
inc ecx
cmp ecx, 6
mov dword ptr [esp + 014h], ecx
jb near ptr loc_75be51
mov ecx, dword ptr [ebp + 014h]
mov edx, dword ptr [ebp + 010h]
mov esi, 3
mov dword ptr [ecx], edx
mov eax, dword ptr [ebp + 010h]
mov ecx, dword ptr [ebp + 014h]
xor edx, edx
mov dword ptr [eax + 4], ecx
mov eax, dword ptr [esp + 018h]
div esi
xor ecx, ecx
mov dword ptr [ebp + 014h], ecx
mov dword ptr [ebp + 010h], ecx
mov edi, dword ptr [ebp + edx*4 + 01Ch]
mov esi, dword ptr [edi + 010h]
cmp ebp, esi
jne short loc_75bf4a
mov esi, dword ptr [edi + 014h]
loc_75bf4a:
cmp esi, ecx
je near ptr loc_75bff4
mov eax, dword ptr [esi + 010h]
test eax, eax
je near ptr loc_75bff4
cmp dword ptr [esp + 018h], 3
jae short loc_75bf6a
mov dx, word ptr [edi + 018h]
jmp short loc_75bf6e
loc_75bf6a:
mov dx, word ptr [edi + 01Ah]
loc_75bf6e:
mov eax, dword ptr [esi + 030h]
test eax, eax
je short loc_75bff4
mov dword ptr [edi + 01Ch], 1
mov eax, dword ptr [esi + 014h]
mov ecx, dword ptr [esi + 010h]
xor ebx, ebx
mov dword ptr [esi + 030h], ebx
mov dword ptr [eax], ecx
mov eax, dword ptr [esi + 010h]
mov ecx, dword ptr [esi + 014h]
push ebx
push edx
push esi
mov dword ptr [eax + 4], ecx
push edi
mov dword ptr [esi + 014h], ebx
mov dword ptr [esi + 010h], ebx
call near ptr __rpTriStripEdgeFindNext
add esp, 010h
cmp eax, ebx
je short loc_75bff4
mov cx, word ptr [edi + 018h]
cmp cx, word ptr [eax + 018h]
je short loc_75bfbe
cmp cx, word ptr [eax + 01Ah]
je short loc_75bfbe
mov dx, word ptr [edi + 01Ah]
jmp short loc_75bfc0
loc_75bfbe:
mov edx, ecx
loc_75bfc0:
mov ecx, dword ptr [esi + 4]
mov ebx, dword ptr [esi]
mov edi, eax
mov dword ptr [ecx], ebx
mov ecx, dword ptr [esi]
mov ebx, dword ptr [esi + 4]
mov dword ptr [ecx + 4], ebx
mov dword ptr [esi + 4], 0
mov dword ptr [esi], 0
mov ecx, dword ptr [eax + 010h]
cmp esi, ecx
jne short loc_75bfea
mov esi, dword ptr [eax + 014h]
jmp short loc_75bfec
loc_75bfea:
mov esi, ecx
loc_75bfec:
test esi, esi
jne near ptr loc_75bf6e
loc_75bff4:
mov esi, dword ptr [ebp + 018h]
xor edx, edx
xor ecx, ecx
mov dword ptr [esp + 014h], ebp
test esi, esi
mov dword ptr [esp + 018h], 0
jbe short loc_75c041
lea edi, [ebp + 01Ch]
loc_75c00e:
mov eax, dword ptr [edi]
mov ebx, dword ptr [eax + 01Ch]
test ebx, ebx
je short loc_75c025
mov ebx, dword ptr [eax + 010h]
test ebx, ebx
je short loc_75c025
mov ebx, dword ptr [eax + 014h]
test ebx, ebx
jne short loc_75c02f
loc_75c025:
inc ecx
add edi, 4
cmp ecx, esi
jb short loc_75c00e
jmp short loc_75c041
loc_75c02f:
mov ecx, dword ptr [ebp + ecx*4 + 01Ch]
mov eax, dword ptr [ecx + 010h]
cmp ebp, eax
jne short loc_75c03f
mov edx, dword ptr [ecx + 014h]
jmp short loc_75c041
loc_75c03f:
mov edx, eax
loc_75c041:
test edx, edx
je short loc_75c093
loc_75c045:
mov esi, dword ptr [edx + 018h]
mov ebp, dword ptr [esp + 014h]
xor ebx, ebx
xor ecx, ecx
test esi, esi
mov dword ptr [esp + 018h], ebp
mov dword ptr [esp + 014h], edx
jbe short loc_75c08d
lea edi, [edx + 01Ch]
loc_75c05f:
mov eax, dword ptr [edi]
cmp dword ptr [eax + 01Ch], 0
je short loc_75c071
cmp ebp, dword ptr [eax + 010h]
je short loc_75c071
cmp ebp, dword ptr [eax + 014h]
jne short loc_75c07b
loc_75c071:
inc ecx
add edi, 4
cmp ecx, esi
jb short loc_75c05f
jmp short loc_75c08d
loc_75c07b:
mov ecx, dword ptr [edx + ecx*4 + 01Ch]
mov eax, dword ptr [ecx + 010h]
cmp edx, eax
jne short loc_75c08b
mov ebx, dword ptr [ecx + 014h]
jmp short loc_75c08d
loc_75c08b:
mov ebx, eax
loc_75c08d:
test ebx, ebx
mov edx, ebx
jne short loc_75c045
loc_75c093:
mov edx, dword ptr [esp + 014h]
mov dword ptr [esp + 024h], 3
add edx, 01Ch
mov dword ptr [esp + 01Ch], edx
loc_75c0a6:
mov eax, dword ptr [esp + 01Ch]
mov edx, dword ptr [esp + 014h]
mov ecx, dword ptr [eax]
mov eax, dword ptr [ecx + 010h]
cmp edx, eax
jne short loc_75c0ba
mov eax, dword ptr [ecx + 014h]
loc_75c0ba:
xor ebp, ebp
cmp eax, ebp
je near ptr loc_75c1e7
mov ecx, dword ptr [eax + 010h]
lea edx, [eax + 010h]
cmp ecx, ebp
mov dword ptr [esp + 020h], edx
je near ptr loc_75c1e7
mov esi, dword ptr [eax + 014h]
mov dword ptr [esi], ecx
mov ecx, dword ptr [edx]
mov esi, dword ptr [eax + 014h]
mov dword ptr [ecx + 4], esi
mov edi, dword ptr [eax + 018h]
cmp edi, ebp
mov dword ptr [eax + 014h], ebp
mov dword ptr [edx], ebp
jbe short loc_75c120
lea esi, [eax + 01Ch]
mov ebx, edi
loc_75c0f4:
mov edx, dword ptr [esi]
mov ecx, dword ptr [edx + 010h]
test ecx, ecx
je short loc_75c107
cmp eax, ecx
je short loc_75c107
cmp dword ptr [ecx + 010h], 0
jne short loc_75c119
loc_75c107:
mov ecx, dword ptr [edx + 014h]
test ecx, ecx
je short loc_75c11a
cmp eax, ecx
je short loc_75c11a
mov edx, dword ptr [ecx + 010h]
test edx, edx
je short loc_75c11a
loc_75c119:
inc ebp
loc_75c11a:
add esi, 4
dec ebx
jne short loc_75c0f4
loc_75c120:
mov edx, dword ptr [esp + ebp*8 + 028h]
mov ecx, dword ptr [esp + 020h]
xor ebp, ebp
test edi, edi
mov dword ptr [ecx], edx
jbe short loc_75c161
lea esi, [eax + 01Ch]
mov ebx, edi
loc_75c135:
mov edx, dword ptr [esi]
mov ecx, dword ptr [edx + 010h]
test ecx, ecx
je short loc_75c148
cmp eax, ecx
je short loc_75c148
cmp dword ptr [ecx + 010h], 0
jne short loc_75c15a
loc_75c148:
mov ecx, dword ptr [edx + 014h]
test ecx, ecx
je short loc_75c15b
cmp eax, ecx
je short loc_75c15b
mov edx, dword ptr [ecx + 010h]
test edx, edx
je short loc_75c15b
loc_75c15a:
inc ebp
loc_75c15b:
add esi, 4
dec ebx
jne short loc_75c135
loc_75c161:
lea edx, [esp + ebp*8 + 028h]
xor ebx, ebx
test edi, edi
mov dword ptr [eax + 014h], edx
jbe short loc_75c19e
lea esi, [eax + 01Ch]
loc_75c171:
mov edx, dword ptr [esi]
mov ecx, dword ptr [edx + 010h]
test ecx, ecx
je short loc_75c185
cmp eax, ecx
je short loc_75c185
mov ebp, dword ptr [ecx + 010h]
test ebp, ebp
jne short loc_75c197
loc_75c185:
mov ecx, dword ptr [edx + 014h]
test ecx, ecx
je short loc_75c198
cmp eax, ecx
je short loc_75c198
mov edx, dword ptr [ecx + 010h]
test edx, edx
je short loc_75c198
loc_75c197:
inc ebx
loc_75c198:
add esi, 4
dec edi
jne short loc_75c171
loc_75c19e:
mov ecx, dword ptr [esp + ebx*8 + 028h]
mov ebx, dword ptr [esp + 020h]
xor ebp, ebp
mov dword ptr [ecx + 4], ebx
mov ecx, dword ptr [eax + 018h]
test ecx, ecx
jbe short loc_75c1e3
lea esi, [eax + 01Ch]
mov edi, ecx
loc_75c1b7:
mov edx, dword ptr [esi]
mov ecx, dword ptr [edx + 010h]
test ecx, ecx
je short loc_75c1ca
cmp eax, ecx
je short loc_75c1ca
cmp dword ptr [ecx + 010h], 0
jne short loc_75c1dc
loc_75c1ca:
mov ecx, dword ptr [edx + 014h]
test ecx, ecx
je short loc_75c1dd
cmp eax, ecx
je short loc_75c1dd
mov edx, dword ptr [ecx + 010h]
test edx, edx
je short loc_75c1dd
loc_75c1dc:
inc ebp
loc_75c1dd:
add esi, 4
dec edi
jne short loc_75c1b7
loc_75c1e3:
mov dword ptr [esp + ebp*8 + 028h], ebx
loc_75c1e7:
mov ecx, dword ptr [esp + 01Ch]
mov eax, dword ptr [esp + 024h]
add ecx, 4
dec eax
mov dword ptr [esp + 01Ch], ecx
mov dword ptr [esp + 024h], eax
jne near ptr loc_75c0a6
mov eax, dword ptr [esp + 018h]
mov edi, dword ptr [esp + 014h]
xor ecx, ecx
mov dword ptr [esp + 014h], eax
test eax, eax
je short loc_75c266
mov esi, dword ptr [eax + 018h]
xor ebx, ebx
test esi, esi
jbe short loc_75c25d
mov ebp, eax
lea edx, [ebp + 01Ch]
loc_75c221:
mov eax, dword ptr [edx]
cmp dword ptr [eax + 01Ch], 0
je short loc_75c233
cmp edi, dword ptr [eax + 010h]
je short loc_75c233
cmp edi, dword ptr [eax + 014h]
jne short loc_75c244
loc_75c233:
inc ecx
add edx, 4
cmp ecx, esi
jb short loc_75c221
mov dword ptr [esp + 018h], ebx
jmp near ptr loc_75c093
loc_75c244:
mov ecx, dword ptr [ebp + ecx*4 + 01Ch]
mov eax, dword ptr [ecx + 010h]
cmp ebp, eax
jne short loc_75c25b
mov ebx, dword ptr [ecx + 014h]
mov dword ptr [esp + 018h], ebx
jmp near ptr loc_75c093
loc_75c25b:
mov ebx, eax
loc_75c25d:
mov dword ptr [esp + 018h], ebx
jmp near ptr loc_75c093
loc_75c266:
xor esi, esi
jmp near ptr loc_75be30
loc_75c26d:
inc ecx
cmp ecx, 4
jb near ptr loc_75be30
mov eax, dword ptr [esp + 04Ch]
pop edi
pop esi
pop ebp
pop ebx
add esp, 038h
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
