.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern OcclusionBox__affectsCamera:near
extern _ZN10COcclusion25NumInteriorOccludersOnMapE:byte
extern _ZN5CGame8currAreaE:byte
extern _ZN9COccluder18ProcessOneOccluderEP15CActiveOccluder:near
extern _interiorOcclBoxes:byte
extern _occlBoxes:byte
extern sub_71e080:near
extern unk_8d5d68:byte
extern unk_8d5d6c:byte
extern unk_8d5d70:byte
extern unk_8d5d74:byte
extern unk_c73cc0:byte
extern unk_c73fb0:byte
extern unk_c78610:byte
extern unk_c78688:byte
public _ZN10COcclusion22ProcessBeforeRenderingEv
public loc_72020b
public loc_720212
public loc_720216
public loc_72025c
public loc_720286
public loc_7202c1
public loc_7202d8
public loc_7202f1
public loc_720304
public loc_720339
public loc_720371
public loc_72039b
public loc_7203d6
public loc_7203e7
public loc_7203f3
public loc_720403
public loc_72042d
public loc_72043a
public loc_720440
public loc_720454
public loc_72049f
public loc_7204b0
public loc_7204b5
public loc_7204ba
.text segment byte public use32 'CODE'
_ZN10COcclusion22ProcessBeforeRenderingEv:
push ecx
mov eax, dword ptr ds:[_ZN5CGame8currAreaE]
push ebx
push ebp
push esi
push edi
xor edi, edi
cmp eax, edi
mov dword ptr ds:[unk_c73cc0], edi
jne near ptr loc_7203f3
mov si, word ptr ds:[unk_8d5d70]
cmp si, -1
jne short loc_72020b
or bp, si
mov si, word ptr ds:[unk_8d5d68]
cmp si, -1
mov word ptr ds:[unk_8d5d74], bp
mov word ptr ds:[unk_8d5d70], si
je near ptr loc_7202f1
jmp short loc_720212
loc_72020b:
mov bp, word ptr ds:[unk_8d5d74]
loc_720212:
mov dword ptr [esp + 010h], edi
loc_720216:
cmp si, -1
je near ptr loc_7202f1
movsx eax, si
lea ebx, [eax + eax*8]
shl ebx, 1
lea ecx, [ebx + _occlBoxes]
call near ptr OcclusionBox__affectsCamera
test al, al
je near ptr loc_7202c1
cmp bp, -1
mov ecx, dword ptr ds:[unk_8d5d70]
jne short loc_72025c
mov ax, word ptr [ebx + unk_c73fb0]
shl ax, 1
sar ax, 1
mov word ptr ds:[unk_8d5d68], ax
jmp short loc_720286
loc_72025c:
xor edx, edx
mov dx, word ptr [ebx + unk_c73fb0]
shl dx, 1
movsx eax, bp
lea eax, [eax + eax*8]
sar edx, 1
xor dx, word ptr [eax*2 + unk_c73fb0]
and edx, 07FFFh
xor word ptr [eax*2 + unk_c73fb0], dx
loc_720286:
mov si, word ptr [ebx + unk_c73fb0]
movsx eax, cx
xor edx, edx
lea eax, [eax + eax*8]
mov dx, word ptr [eax*2 + unk_c73fb0]
xor dx, word ptr ds:[unk_8d5d6c]
shl si, 1
sar si, 1
mov word ptr ds:[unk_8d5d6c], cx
and edx, 07FFFh
xor word ptr [eax*2 + unk_c73fb0], dx
jmp short loc_7202d8
loc_7202c1:
mov bp, si
mov si, word ptr [ebx + unk_c73fb0]
shl si, 1
mov word ptr ds:[unk_8d5d74], bp
sar si, 1
loc_7202d8:
mov eax, dword ptr [esp + 010h]
inc eax
cmp eax, 010h
mov word ptr ds:[unk_8d5d70], si
mov dword ptr [esp + 010h], eax
jl near ptr loc_720216
loc_7202f1:
mov esi, dword ptr ds:[unk_8d5d6c]
or ebp, 0FFFFFFFFh
cmp si, -1
je near ptr loc_72043a
loc_720304:
cmp edi, 01Ch
jge short loc_720339
imul edi, edi, 0ACh
movsx eax, si
lea ecx, [eax + eax*8]
add edi, offset unk_c78610
push edi
lea ecx, [ecx*2 + _occlBoxes]
call near ptr _ZN9COccluder18ProcessOneOccluderEP15CActiveOccluder
test al, al
mov edi, dword ptr ds:[unk_c73cc0]
je short loc_720339
inc edi
mov dword ptr ds:[unk_c73cc0], edi
loc_720339:
movsx eax, si
lea ebx, [eax + eax*8]
shl ebx, 1
lea ecx, [ebx + _occlBoxes]
call near ptr OcclusionBox__affectsCamera
test al, al
jne near ptr loc_7203d6
cmp bp, -1
mov ecx, esi
jne short loc_720371
mov ax, word ptr [ebx + unk_c73fb0]
shl ax, 1
sar ax, 1
mov word ptr ds:[unk_8d5d6c], ax
jmp short loc_72039b
loc_720371:
xor edx, edx
mov dx, word ptr [ebx + unk_c73fb0]
shl dx, 1
movsx eax, bp
lea eax, [eax + eax*8]
sar edx, 1
xor dx, word ptr [eax*2 + unk_c73fb0]
and edx, 07FFFh
xor word ptr [eax*2 + unk_c73fb0], dx
loc_72039b:
mov si, word ptr [ebx + unk_c73fb0]
movsx eax, cx
xor edx, edx
lea eax, [eax + eax*8]
mov dx, word ptr [eax*2 + unk_c73fb0]
xor dx, word ptr ds:[unk_8d5d68]
shl si, 1
sar si, 1
mov word ptr ds:[unk_8d5d68], cx
and edx, 07FFFh
xor word ptr [eax*2 + unk_c73fb0], dx
jmp short loc_7203e7
loc_7203d6:
mov ebp, esi
xor esi, esi
mov si, word ptr [ebx + unk_c73fb0]
shl si, 1
sar si, 1
loc_7203e7:
cmp si, -1
jne near ptr loc_720304
jmp short loc_72043a
loc_7203f3:
mov eax, dword ptr ds:[_ZN10COcclusion25NumInteriorOccludersOnMapE]
xor esi, esi
cmp eax, edi
jle short loc_72043a
mov ebx, offset _interiorOcclBoxes
loc_720403:
cmp edi, 01Ch
jge short loc_72042d
imul edi, edi, 0ACh
add edi, offset unk_c78610
push edi
mov ecx, ebx
call near ptr _ZN9COccluder18ProcessOneOccluderEP15CActiveOccluder
test al, al
mov edi, dword ptr ds:[unk_c73cc0]
je short loc_72042d
inc edi
mov dword ptr ds:[unk_c73cc0], edi
loc_72042d:
mov eax, dword ptr ds:[_ZN10COcclusion25NumInteriorOccludersOnMapE]
inc esi
add ebx, 012h
cmp esi, eax
jl short loc_720403
loc_72043a:
xor ebp, ebp
test edi, edi
jle short loc_7204ba
loc_720440:
xor esi, esi
test edi, edi
jle short loc_7204b5
mov ebx, ebp
imul ebx, ebx, 0ACh
add ebx, offset unk_c78610
loc_720454:
cmp ebp, esi
je short loc_7204b0
mov eax, esi
imul eax, eax, 0ACh
mov cx, word ptr [eax + unk_c78688]
cmp cx, word ptr [ebx + 078h]
jge short loc_7204b0
lea edx, [eax + unk_c78610]
push edx
push ebx
call near ptr sub_71e080
add esp, 8
test al, al
je short loc_7204b0
lea eax, [edi - 1]
cmp ebp, eax
jge short loc_72049f
mov ecx, eax
sub ecx, ebp
imul ecx, ecx, 0ACh
shr ecx, 2
lea esi, [ebx + 0ACh]
mov edi, ebx
rep movsd
loc_72049f:
mov edi, eax
dec ebp
mov dword ptr ds:[unk_c73cc0], edi
mov esi, edi
sub ebx, 0ACh
loc_7204b0:
inc esi
cmp esi, edi
jl short loc_720454
loc_7204b5:
inc ebp
cmp ebp, edi
jl short loc_720440
loc_7204ba:
pop edi
pop esi
pop ebp
pop ebx
pop ecx
ret
.text ends
end
