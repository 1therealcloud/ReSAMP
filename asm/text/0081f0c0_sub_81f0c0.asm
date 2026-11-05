.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public sub_81f0c0
public loc_81f1b1
public loc_81f22b
public loc_81f2ec
public loc_81f2ee
public loc_81f32e
public loc_81f330
.text segment byte public use32 'CODE'
sub_81f0c0:
sub esp, 030h
push ebx
mov ebx, dword ptr [esp + 03Ch]
push ebp
push esi
movzx cx, byte ptr [ebx + 1]
movzx ax, byte ptr [ebx]
mov word ptr [esp + 0Eh], cx
mov esi, dword ptr [esp + 0Eh]
and esi, 0FFFFh
mov word ptr [esp + 0Ch], ax
cmp ax, cx
mov ecx, dword ptr [esp + 0Ch]
push edi
jbe near ptr loc_81f1b1
and ecx, 0FFFFh
lea eax, [ecx + ecx*2]
lea edi, [esi + eax*2]
mov eax, 092492493h
imul edi
add edx, edi
sar edx, 2
mov eax, edx
shr eax, 01Fh
add edx, eax
mov eax, 092492493h
mov word ptr [esp + 014h], dx
lea edx, [ecx + ecx*4]
lea edi, [edx + esi*2]
imul edi
add edx, edi
sar edx, 2
mov eax, edx
shr eax, 01Fh
add edx, eax
mov eax, 092492493h
mov word ptr [esp + 016h], dx
lea edx, [esi + esi*2]
lea edi, [edx + ecx*4]
imul edi
add edx, edi
sar edx, 2
mov eax, edx
shr eax, 01Fh
add edx, eax
mov eax, 092492493h
mov word ptr [esp + 018h], dx
lea edx, [ecx + ecx*2]
lea edi, [edx + esi*4]
imul edi
add edx, edi
sar edx, 2
mov eax, edx
shr eax, 01Fh
add edx, eax
mov eax, 092492493h
mov word ptr [esp + 01Ah], dx
lea edx, [esi + esi*4]
lea edi, [edx + ecx*2]
imul edi
add edx, edi
sar edx, 2
mov eax, edx
shr eax, 01Fh
add edx, eax
mov eax, 092492493h
mov word ptr [esp + 01Ch], dx
lea edx, [esi + esi*2]
lea ecx, [ecx + edx*2]
imul ecx
add edx, ecx
sar edx, 2
mov eax, edx
shr eax, 01Fh
add edx, eax
mov word ptr [esp + 01Eh], dx
jmp short loc_81f22b
loc_81f1b1:
and ecx, 0FFFFh
mov eax, 066666667h
mov word ptr [esp + 01Ch], 0
mov word ptr [esp + 01Eh], 0FFh
lea edx, [esi + ecx*4]
imul edx
sar edx, 1
mov eax, edx
shr eax, 01Fh
add edx, eax
mov eax, 066666667h
mov word ptr [esp + 014h], dx
lea edx, [ecx + ecx*2]
lea edx, [edx + esi*2]
imul edx
sar edx, 1
mov eax, edx
shr eax, 01Fh
add edx, eax
mov eax, 066666667h
mov word ptr [esp + 016h], dx
lea edx, [esi + esi*2]
lea edx, [edx + ecx*2]
lea ecx, [ecx + esi*4]
imul edx
sar edx, 1
mov eax, edx
shr eax, 01Fh
add edx, eax
mov eax, 066666667h
mov word ptr [esp + 018h], dx
imul ecx
sar edx, 1
mov ecx, edx
shr ecx, 01Fh
add edx, ecx
mov word ptr [esp + 01Ah], dx
loc_81f22b:
mov eax, dword ptr [ebx + 2]
mov esi, 4
mov dl, al
shr eax, 3
and dl, 7
mov cl, al
shr eax, 3
mov byte ptr [esp + 020h], dl
and cl, 7
mov dl, al
mov byte ptr [esp + 021h], cl
shr eax, 3
and dl, 7
mov cl, al
shr eax, 3
mov byte ptr [esp + 022h], dl
and cl, 7
mov dl, al
mov byte ptr [esp + 023h], cl
shr eax, 3
and dl, 7
mov cl, al
shr eax, 3
mov byte ptr [esp + 024h], dl
mov dl, al
shr eax, 3
and al, 7
and cl, 7
mov byte ptr [esp + 027h], al
mov eax, dword ptr [ebx + 5]
mov byte ptr [esp + 025h], cl
and dl, 7
mov cl, al
mov byte ptr [esp + 026h], dl
shr eax, 3
and cl, 7
mov dl, al
shr eax, 3
mov byte ptr [esp + 028h], cl
and dl, 7
mov cl, al
mov byte ptr [esp + 029h], dl
shr eax, 3
and cl, 7
mov dl, al
shr eax, 3
mov byte ptr [esp + 02Ah], cl
and dl, 7
mov cl, al
mov byte ptr [esp + 02Bh], dl
shr eax, 3
and cl, 7
mov dl, al
shr eax, 3
mov byte ptr [esp + 02Ch], cl
mov cl, al
shr eax, 3
and cl, 7
and dl, 7
and al, 7
mov byte ptr [esp + 02Eh], cl
mov byte ptr [esp + 02Dh], dl
mov byte ptr [esp + 02Fh], al
xor ecx, ecx
loc_81f2ec:
xor eax, eax
loc_81f2ee:
lea edx, [ecx + eax*1]
xor ebx, ebx
mov bl, byte ptr [esp + edx*1 + 020h]
lea edx, [ecx + eax*1]
inc eax
mov bl, byte ptr [esp + ebx*2 + 010h]
cmp eax, 4
mov byte ptr [esp + edx*1 + 030h], bl
jl short loc_81f2ee
add ecx, 4
dec esi
jne short loc_81f2ec
mov eax, dword ptr [esp + 04Ch]
mov edi, dword ptr [esp + 050h]
lea esi, [esp + 030h]
mov ebp, 4
lea ecx, [eax*4 - 010h]
mov eax, dword ptr [esp + 044h]
mov dword ptr [esp + 048h], ecx
loc_81f32e:
xor ecx, ecx
loc_81f330:
mov ebx, dword ptr [eax]
xor edx, edx
mov dl, byte ptr [esi + ecx*1]
and ebx, edi
shl edx, 018h
or edx, ebx
mov dword ptr [eax], edx
add eax, 4
inc ecx
cmp ecx, 4
jl short loc_81f330
mov edx, dword ptr [esp + 048h]
add esi, 4
add eax, edx
dec ebp
jne short loc_81f32e
pop edi
pop esi
pop ebp
pop ebx
add esp, 030h
ret
db 090h,090h,090h
.text ends
end
