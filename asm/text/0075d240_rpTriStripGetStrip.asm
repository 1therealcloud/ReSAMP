.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public __rpTriStripGetStrip
public loc_75d260
public loc_75d274
public loc_75d27e
public loc_75d28c
public loc_75d2d0
public loc_75d2e1
public loc_75d2f3
public loc_75d2fd
public loc_75d311
public loc_75d315
public loc_75d33f
public loc_75d34b
public loc_75d35c
public loc_75d364
public loc_75d37d
public loc_75d3a7
public loc_75d3b3
public loc_75d3c8
public loc_75d3d5
public loc_75d3e5
public loc_75d3fd
public loc_75d401
public loc_75d414
public loc_75d439
public loc_75d450
public loc_75d461
public loc_75d46c
public loc_75d470
public loc_75d48b
public loc_75d49d
public loc_75d4a5
.text segment byte public use32 'CODE'
__rpTriStripGetStrip:
sub esp, 0Ch
xor ecx, ecx
push ebx
push ebp
mov ebp, dword ptr [esp + 01Ch]
push esi
mov esi, dword ptr [esp + 01Ch]
xor ebx, ebx
mov dword ptr [ebp], esi
push edi
mov edx, dword ptr [esi + 018h]
test edx, edx
jbe short loc_75d28c
lea edi, [esi + 01Ch]
loc_75d260:
mov eax, dword ptr [edi]
cmp dword ptr [eax + 01Ch], 0
je short loc_75d274
cmp dword ptr [eax + 010h], 0
je short loc_75d274
cmp dword ptr [eax + 014h], 0
jne short loc_75d27e
loc_75d274:
inc ecx
add edi, 4
cmp ecx, edx
jb short loc_75d260
jmp short loc_75d28c
loc_75d27e:
mov ecx, dword ptr [esi + ecx*4 + 01Ch]
mov ebx, dword ptr [ecx + 010h]
cmp esi, ebx
jne short loc_75d28c
mov ebx, dword ptr [ecx + 014h]
loc_75d28c:
mov eax, dword ptr [esp + 028h]
xor ecx, ecx
cmp ebx, ecx
mov dword ptr [eax], ebx
jne short loc_75d2d0
mov edx, dword ptr [ebp]
pop edi
pop esi
mov ax, word ptr [edx + 028h]
mov edx, dword ptr [esp + 028h]
mov word ptr [edx], ax
mov eax, dword ptr [ebp]
mov dx, word ptr [eax + 02Ah]
mov eax, dword ptr [esp + 02Ch]
mov word ptr [eax], dx
mov edx, dword ptr [ebp]
pop ebp
pop ebx
mov ax, word ptr [edx + 02Ch]
mov edx, dword ptr [esp + 028h]
mov word ptr [edx], ax
mov eax, dword ptr [esp + 01Ch]
mov dword ptr [eax], ecx
add esp, 0Ch
ret
loc_75d2d0:
mov edx, dword ptr [ebx + 018h]
mov edi, dword ptr [ebp]
cmp edx, ecx
mov dword ptr [esp + 020h], ecx
jbe short loc_75d315
lea esi, [ebx + 01Ch]
loc_75d2e1:
mov eax, dword ptr [esi]
cmp dword ptr [eax + 01Ch], 0
je short loc_75d2f3
cmp edi, dword ptr [eax + 010h]
je short loc_75d2f3
cmp edi, dword ptr [eax + 014h]
jne short loc_75d2fd
loc_75d2f3:
inc ecx
add esi, 4
cmp ecx, edx
jb short loc_75d2e1
jmp short loc_75d315
loc_75d2fd:
mov ecx, dword ptr [ebx + ecx*4 + 01Ch]
mov eax, dword ptr [ecx + 010h]
cmp ebx, eax
jne short loc_75d311
mov ecx, dword ptr [ecx + 014h]
mov dword ptr [esp + 020h], ecx
jmp short loc_75d315
loc_75d311:
mov dword ptr [esp + 020h], eax
loc_75d315:
mov edx, dword ptr [esp + 02Ch]
mov eax, dword ptr [esp + 020h]
test eax, eax
mov dword ptr [edx], eax
jne short loc_75d37d
mov ebx, dword ptr [ebp]
mov eax, dword ptr [esp + 028h]
xor edi, edi
mov ebp, dword ptr [ebx + 018h]
mov eax, dword ptr [eax]
test ebp, ebp
mov dword ptr [esp + 02Ch], eax
jbe short loc_75d364
mov edx, dword ptr [eax + 018h]
add ebx, 028h
loc_75d33f:
xor ecx, ecx
test edx, edx
jbe short loc_75d35c
mov si, word ptr [ebx]
add eax, 028h
loc_75d34b:
cmp si, word ptr [eax]
je short loc_75d364
inc ecx
add eax, 2
cmp ecx, edx
jb short loc_75d34b
mov eax, dword ptr [esp + 02Ch]
loc_75d35c:
inc edi
add ebx, 2
cmp edi, ebp
jb short loc_75d33f
loc_75d364:
mov ecx, dword ptr [esp + 024h]
mov ebp, ecx
mov eax, dword ptr [ecx]
mov dx, word ptr [eax + edi*2 + 028h]
mov eax, dword ptr [esp + 038h]
mov word ptr [eax], dx
jmp near ptr loc_75d414
loc_75d37d:
mov ecx, dword ptr [esp + 028h]
mov eax, dword ptr [ebp]
mov dword ptr [esp + 02Ch], 0
mov esi, dword ptr [ecx]
mov ecx, dword ptr [eax + 018h]
test ecx, ecx
mov dword ptr [esp + 014h], esi
mov dword ptr [esp + 018h], ecx
jbe short loc_75d401
mov ebp, dword ptr [esi + 018h]
add eax, 028h
mov dword ptr [esp + 010h], eax
loc_75d3a7:
xor ebx, ebx
test ebp, ebp
jbe short loc_75d3e5
mov di, word ptr [eax]
add esi, 028h
loc_75d3b3:
cmp di, word ptr [esi]
jne short loc_75d3d5
mov ecx, dword ptr [esp + 020h]
xor eax, eax
mov edx, dword ptr [ecx + 018h]
test edx, edx
jbe short loc_75d3d5
add ecx, 028h
loc_75d3c8:
cmp di, word ptr [ecx]
je short loc_75d3fd
inc eax
add ecx, 2
cmp eax, edx
jb short loc_75d3c8
loc_75d3d5:
inc ebx
add esi, 2
cmp ebx, ebp
jb short loc_75d3b3
mov esi, dword ptr [esp + 014h]
mov ecx, dword ptr [esp + 018h]
loc_75d3e5:
mov edx, dword ptr [esp + 02Ch]
mov eax, dword ptr [esp + 010h]
inc edx
add eax, 2
cmp edx, ecx
mov dword ptr [esp + 02Ch], edx
mov dword ptr [esp + 010h], eax
jb short loc_75d3a7
loc_75d3fd:
mov ebp, dword ptr [esp + 024h]
loc_75d401:
mov eax, dword ptr [ebp]
mov edx, dword ptr [esp + 02Ch]
mov ecx, dword ptr [esp + 038h]
mov ax, word ptr [eax + edx*2 + 028h]
mov word ptr [ecx], ax
loc_75d414:
mov ebx, dword ptr [ebp]
mov edx, dword ptr [esp + 028h]
xor esi, esi
mov eax, dword ptr [ebx + 018h]
mov ecx, dword ptr [edx]
test eax, eax
mov dword ptr [esp + 02Ch], ecx
jbe short loc_75d470
mov eax, dword ptr [esp + 038h]
lea ebp, [ebx + 028h]
mov dx, word ptr [eax]
mov word ptr [esp + 028h], dx
loc_75d439:
mov di, word ptr [ebp]
cmp word ptr [esp + 028h], di
je short loc_75d461
mov edx, dword ptr [ecx + 018h]
xor eax, eax
test edx, edx
jbe short loc_75d461
add ecx, 028h
loc_75d450:
cmp di, word ptr [ecx]
je short loc_75d46c
inc eax
add ecx, 2
cmp eax, edx
jb short loc_75d450
mov ecx, dword ptr [esp + 02Ch]
loc_75d461:
mov eax, dword ptr [ebx + 018h]
inc esi
add ebp, 2
cmp esi, eax
jb short loc_75d439
loc_75d46c:
mov ebp, dword ptr [esp + 024h]
loc_75d470:
mov eax, dword ptr [esp + 034h]
mov si, word ptr [ebx + esi*2 + 028h]
mov word ptr [eax], si
mov ebx, dword ptr [ebp]
xor eax, eax
mov ecx, dword ptr [ebx + 018h]
test ecx, ecx
jbe short loc_75d4a5
lea edi, [ebx + 028h]
loc_75d48b:
mov dx, word ptr [edi]
cmp si, dx
je short loc_75d49d
mov ebp, dword ptr [esp + 038h]
cmp word ptr [ebp], dx
jne short loc_75d4a5
loc_75d49d:
inc eax
add edi, 2
cmp eax, ecx
jb short loc_75d48b
loc_75d4a5:
mov edx, dword ptr [esp + 030h]
mov cx, word ptr [ebx + eax*2 + 028h]
pop edi
pop esi
pop ebp
mov word ptr [edx], cx
pop ebx
add esp, 0Ch
ret
db 090h,090h,090h,090h,090h,090h,090h
.text ends
end
