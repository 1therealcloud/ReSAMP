.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _AmbientSaturated:byte
extern __RwD3DDevice:byte
extern d3dmaterial:byte
extern unk_859a3c:byte
extern unk_8e241c:byte
extern unk_8e2420:byte
extern unk_8e253c:byte
extern unk_8e2540:byte
extern unk_8e2544:byte
extern unk_8e2548:byte
extern unk_8e254c:byte
extern unk_8e2550:byte
extern unk_8e2568:byte
extern unk_8e256c:byte
extern unk_8e2570:byte
extern unk_c98af8:byte
extern unk_c98b40:byte
extern unk_c99628:byte
extern unk_c9962c:byte
extern unk_c99638:byte
extern unk_c9963c:byte
extern unk_c99668:byte
extern unk_c9966c:byte
extern unk_c99670:byte
extern unk_c99674:byte
extern unk_c9a5d8:byte
extern unk_c9a5dc:byte
extern unk_c9a5e0:byte
extern unk_c9a5ec:byte
extern unk_c9a5f4:byte
extern unk_c9a5f8:byte
extern unk_c9a5fc:byte
extern unk_c9a600:byte
public _RwD3D9SetSurfaceProperties
public loc_7fc545
public loc_7fc66c
public loc_7fc672
public loc_7fc6a2
public loc_7fc6d2
public loc_7fc702
public loc_7fc777
public loc_7fc7af
public loc_7fc7b5
public loc_7fc7e5
public loc_7fc815
public loc_7fc845
public loc_7fc8ba
public loc_7fc916
public loc_7fc91b
public loc_7fc94a
public loc_7fc980
public loc_7fc9b9
public loc_7fc9e4
public loc_7fca13
public loc_7fca31
public loc_7fca65
public loc_7fca87
.text segment byte public use32 'CODE'
_RwD3D9SetSurfaceProperties:
mov ecx, dword ptr [esp + 4]
mov edx, dword ptr [esp + 0Ch]
mov eax, dword ptr ds:[unk_c9a5fc]
push esi
mov esi, dword ptr [ecx + 8]
and edx, 048h
cmp eax, esi
mov eax, dword ptr [esp + 0Ch]
push edi
jne short loc_7fc545
mov esi, dword ptr ds:[unk_c9a600]
mov edi, dword ptr [ecx]
cmp esi, edi
jne short loc_7fc545
mov esi, dword ptr ds:[unk_c9a5f8]
mov edi, dword ptr [eax]
cmp esi, edi
jne short loc_7fc545
cmp dword ptr ds:[unk_c9a5f4], edx
jne short loc_7fc545
mov esi, dword ptr ds:[unk_c9a5d8]
mov edi, dword ptr ds:[_AmbientSaturated]
cmp esi, edi
jne short loc_7fc545
mov esi, dword ptr ds:[unk_c9a5dc]
mov edi, dword ptr ds:[unk_8e241c]
cmp esi, edi
jne short loc_7fc545
mov esi, dword ptr ds:[unk_c9a5e0]
mov edi, dword ptr ds:[unk_8e2420]
cmp esi, edi
jne short loc_7fc545
pop edi
mov eax, 1
pop esi
ret
loc_7fc545:
mov esi, dword ptr [ecx + 8]
or edi, 0FFFFFFFFh
mov dword ptr ds:[unk_c9a5fc], esi
mov esi, dword ptr [ecx]
mov dword ptr ds:[unk_c9a600], esi
mov esi, dword ptr [eax]
mov dword ptr ds:[unk_c9a5f8], esi
mov esi, dword ptr ds:[_AmbientSaturated]
mov dword ptr ds:[unk_c9a5d8], esi
mov esi, dword ptr ds:[unk_8e241c]
mov dword ptr ds:[unk_c9a5dc], esi
mov esi, dword ptr ds:[unk_8e2420]
test dl, 040h
push ebx
mov dword ptr ds:[unk_c9a5f4], edx
mov dword ptr ds:[unk_c9a5e0], esi
je near ptr loc_7fc8ba
cmp dword ptr [eax], edi
je near ptr loc_7fc8ba
fld dword ptr [ecx + 8]
fmul dword ptr ds:[unk_859a3c]
xor ebx, ebx
mov esi, 1
mov bl, byte ptr [eax]
mov dword ptr [esp + 018h], ebx
xor ebx, ebx
fild dword ptr [esp + 018h]
fmul st(0), st(1)
fstp dword ptr ds:[d3dmaterial]
mov bl, byte ptr [eax + 1]
mov dword ptr [esp + 018h], ebx
xor ebx, ebx
fild dword ptr [esp + 018h]
fmul st(0), st(1)
fstp dword ptr ds:[unk_8e253c]
mov bl, byte ptr [eax + 2]
mov dword ptr [esp + 018h], ebx
xor ebx, ebx
fild dword ptr [esp + 018h]
fmul st(0), st(1)
fstp dword ptr ds:[unk_8e2540]
mov bl, byte ptr [eax + 3]
fstp st(0)
mov dword ptr [esp + 018h], ebx
xor ebx, ebx
fild dword ptr [esp + 018h]
test dl, 8
fmul dword ptr ds:[unk_859a3c]
fstp dword ptr ds:[unk_8e2544]
fld dword ptr [ecx]
fmul dword ptr ds:[unk_859a3c]
je near ptr loc_7fc777
xor ecx, ecx
xor edx, edx
mov ch, byte ptr [eax + 3]
mov dl, byte ptr [eax + 1]
mov cl, byte ptr [eax]
shl ecx, 8
or ecx, edx
xor edx, edx
mov dl, byte ptr [eax + 2]
shl ecx, 8
or ecx, edx
mov edx, dword ptr ds:[unk_c99628]
cmp edx, ecx
je short loc_7fc66c
mov dword ptr ds:[unk_c99628], ecx
mov ecx, dword ptr ds:[unk_c9962c]
cmp ecx, ebx
jne short loc_7fc66c
mov ecx, dword ptr ds:[unk_c9a5ec]
mov dword ptr ds:[unk_c9962c], esi
mov dword ptr [ecx*4 + unk_c98b40], 08Bh
inc ecx
mov dword ptr ds:[unk_c9a5ec], ecx
jmp short loc_7fc672
loc_7fc66c:
mov ecx, dword ptr ds:[unk_c9a5ec]
loc_7fc672:
cmp dword ptr ds:[unk_c99638], esi
je short loc_7fc6a2
mov edx, dword ptr ds:[unk_c9963c]
mov dword ptr ds:[unk_c99638], esi
cmp edx, ebx
jne short loc_7fc6a2
mov dword ptr [ecx*4 + unk_c98b40], 08Dh
inc ecx
mov dword ptr ds:[unk_c9963c], esi
mov dword ptr ds:[unk_c9a5ec], ecx
loc_7fc6a2:
cmp dword ptr ds:[unk_c99668], esi
je short loc_7fc6d2
mov edx, dword ptr ds:[unk_c9966c]
mov dword ptr ds:[unk_c99668], esi
cmp edx, ebx
jne short loc_7fc6d2
mov dword ptr [ecx*4 + unk_c98b40], 093h
inc ecx
mov dword ptr ds:[unk_c9966c], esi
mov dword ptr ds:[unk_c9a5ec], ecx
loc_7fc6d2:
cmp dword ptr ds:[unk_c99670], ebx
je short loc_7fc702
mov edx, dword ptr ds:[unk_c99674]
mov dword ptr ds:[unk_c99670], ebx
cmp edx, ebx
jne short loc_7fc702
mov dword ptr [ecx*4 + unk_c98b40], 094h
inc ecx
mov dword ptr ds:[unk_c99674], esi
mov dword ptr ds:[unk_c9a5ec], ecx
loc_7fc702:
xor ecx, ecx
mov dword ptr ds:[unk_8e2548], 0
mov dword ptr ds:[unk_8e254c], 0
mov dword ptr ds:[unk_8e2550], 0
mov cl, byte ptr [eax]
xor edx, edx
mov dword ptr [esp + 018h], ecx
xor ecx, ecx
fild dword ptr [esp + 018h]
fmul dword ptr ds:[_AmbientSaturated]
fmul st(0), st(1)
fstp dword ptr ds:[unk_8e2568]
mov dl, byte ptr [eax + 1]
mov dword ptr [esp + 018h], edx
fild dword ptr [esp + 018h]
fmul dword ptr ds:[unk_8e241c]
fmul st(0), st(1)
fstp dword ptr ds:[unk_8e256c]
mov cl, byte ptr [eax + 2]
mov dword ptr [esp + 018h], ecx
fild dword ptr [esp + 018h]
fmul dword ptr ds:[unk_8e2420]
fmul st(0), st(1)
fstp dword ptr ds:[unk_8e2570]
fstp st(0)
jmp near ptr loc_7fca87
loc_7fc777:
cmp dword ptr ds:[unk_c99628], edi
je short loc_7fc7af
mov ecx, dword ptr ds:[unk_c9962c]
mov dword ptr ds:[unk_c99628], edi
cmp ecx, ebx
jne short loc_7fc7af
mov ecx, dword ptr ds:[unk_c9a5ec]
mov dword ptr ds:[unk_c9962c], esi
mov dword ptr [ecx*4 + unk_c98b40], 08Bh
inc ecx
mov dword ptr ds:[unk_c9a5ec], ecx
jmp short loc_7fc7b5
loc_7fc7af:
mov ecx, dword ptr ds:[unk_c9a5ec]
loc_7fc7b5:
cmp dword ptr ds:[unk_c99638], ebx
je short loc_7fc7e5
mov edx, dword ptr ds:[unk_c9963c]
mov dword ptr ds:[unk_c99638], ebx
cmp edx, ebx
jne short loc_7fc7e5
mov dword ptr [ecx*4 + unk_c98b40], 08Dh
inc ecx
mov dword ptr ds:[unk_c9963c], esi
mov dword ptr ds:[unk_c9a5ec], ecx
loc_7fc7e5:
cmp dword ptr ds:[unk_c99668], ebx
je short loc_7fc815
mov edx, dword ptr ds:[unk_c9966c]
mov dword ptr ds:[unk_c99668], ebx
cmp edx, ebx
jne short loc_7fc815
mov dword ptr [ecx*4 + unk_c98b40], 093h
inc ecx
mov dword ptr ds:[unk_c9966c], esi
mov dword ptr ds:[unk_c9a5ec], ecx
loc_7fc815:
cmp dword ptr ds:[unk_c99670], ebx
je short loc_7fc845
mov edx, dword ptr ds:[unk_c99674]
mov dword ptr ds:[unk_c99670], ebx
cmp edx, ebx
jne short loc_7fc845
mov dword ptr [ecx*4 + unk_c98b40], 094h
inc ecx
mov dword ptr ds:[unk_c99674], esi
mov dword ptr ds:[unk_c9a5ec], ecx
loc_7fc845:
xor edx, edx
xor ecx, ecx
mov dl, byte ptr [eax]
mov dword ptr [esp + 018h], edx
xor edx, edx
fild dword ptr [esp + 018h]
fmul dword ptr ds:[_AmbientSaturated]
fmul st(0), st(1)
fstp dword ptr ds:[unk_8e2548]
mov cl, byte ptr [eax + 1]
mov dword ptr [esp + 018h], ecx
fild dword ptr [esp + 018h]
fmul dword ptr ds:[unk_8e241c]
fmul st(0), st(1)
fstp dword ptr ds:[unk_8e254c]
mov dl, byte ptr [eax + 2]
mov dword ptr ds:[unk_8e2568], 0
mov dword ptr [esp + 018h], edx
mov dword ptr ds:[unk_8e256c], 0
fild dword ptr [esp + 018h]
mov dword ptr ds:[unk_8e2570], 0
fmul dword ptr ds:[unk_8e2420]
fmul st(0), st(1)
fstp dword ptr ds:[unk_8e2550]
fstp st(0)
jmp near ptr loc_7fca87
loc_7fc8ba:
fld dword ptr [ecx + 8]
mov eax, dword ptr ds:[unk_c99628]
xor ebx, ebx
fst dword ptr ds:[d3dmaterial]
fst dword ptr ds:[unk_8e253c]
fstp dword ptr ds:[unk_8e2540]
cmp eax, edi
mov dword ptr ds:[unk_8e2544], 03F800000h
mov esi, 1
je short loc_7fc916
mov eax, dword ptr ds:[unk_c9962c]
mov dword ptr ds:[unk_c99628], edi
cmp eax, ebx
jne short loc_7fc916
mov eax, dword ptr ds:[unk_c9a5ec]
mov dword ptr ds:[unk_c9962c], esi
mov dword ptr [eax*4 + unk_c98b40], 08Bh
inc eax
mov dword ptr ds:[unk_c9a5ec], eax
jmp short loc_7fc91b
loc_7fc916:
mov eax, dword ptr ds:[unk_c9a5ec]
loc_7fc91b:
cmp dword ptr ds:[unk_c99668], ebx
je short loc_7fc94a
mov edi, dword ptr ds:[unk_c9966c]
mov dword ptr ds:[unk_c99668], ebx
cmp edi, ebx
jne short loc_7fc94a
mov dword ptr [eax*4 + unk_c98b40], 093h
inc eax
mov dword ptr ds:[unk_c9966c], esi
mov dword ptr ds:[unk_c9a5ec], eax
loc_7fc94a:
test dl, 8
mov edx, dword ptr ds:[unk_c99638]
je short loc_7fc9b9
cmp edx, esi
je short loc_7fc980
mov edx, dword ptr ds:[unk_c9963c]
mov dword ptr ds:[unk_c99638], esi
cmp edx, ebx
jne short loc_7fc980
mov dword ptr [eax*4 + unk_c98b40], 08Dh
inc eax
mov dword ptr ds:[unk_c9963c], esi
mov dword ptr ds:[unk_c9a5ec], eax
loc_7fc980:
cmp dword ptr ds:[unk_c99670], esi
je near ptr loc_7fca31
mov edx, dword ptr ds:[unk_c99674]
mov dword ptr ds:[unk_c99670], esi
cmp edx, ebx
jne near ptr loc_7fca31
mov dword ptr [eax*4 + unk_c98b40], 094h
inc eax
mov dword ptr ds:[unk_c99674], esi
mov dword ptr ds:[unk_c9a5ec], eax
jmp short loc_7fca31
loc_7fc9b9:
cmp edx, ebx
je short loc_7fc9e4
mov edx, dword ptr ds:[unk_c9963c]
mov dword ptr ds:[unk_c99638], ebx
cmp edx, ebx
jne short loc_7fc9e4
mov dword ptr [eax*4 + unk_c98b40], 08Dh
inc eax
mov dword ptr ds:[unk_c9963c], esi
mov dword ptr ds:[unk_c9a5ec], eax
loc_7fc9e4:
cmp dword ptr ds:[unk_c99670], ebx
je short loc_7fca13
mov edx, dword ptr ds:[unk_c99674]
mov dword ptr ds:[unk_c99670], ebx
cmp edx, ebx
jne short loc_7fca13
mov dword ptr [eax*4 + unk_c98b40], 094h
inc eax
mov dword ptr ds:[unk_c99674], esi
mov dword ptr ds:[unk_c9a5ec], eax
loc_7fca13:
mov dword ptr ds:[unk_8e2568], 0
mov dword ptr ds:[unk_8e256c], 0
mov dword ptr ds:[unk_8e2570], 0
loc_7fca31:
cmp dword ptr [ecx], 03F800000h
je short loc_7fca65
fld dword ptr ds:[_AmbientSaturated]
fmul dword ptr [ecx]
fstp dword ptr ds:[unk_8e2548]
fld dword ptr ds:[unk_8e241c]
fmul dword ptr [ecx]
fstp dword ptr ds:[unk_8e254c]
fld dword ptr ds:[unk_8e2420]
fmul dword ptr [ecx]
fstp dword ptr ds:[unk_8e2550]
jmp short loc_7fca87
loc_7fca65:
mov eax, dword ptr ds:[_AmbientSaturated]
mov ecx, dword ptr ds:[unk_8e241c]
mov edx, dword ptr ds:[unk_8e2420]
mov dword ptr ds:[unk_8e2548], eax
mov dword ptr ds:[unk_8e254c], ecx
mov dword ptr ds:[unk_8e2550], edx
loc_7fca87:
mov eax, dword ptr ds:[__RwD3DDevice]
mov ecx, 011h
mov esi, offset d3dmaterial
mov edi, offset unk_c98af8
rep movsd
mov ecx, dword ptr [eax]
push offset d3dmaterial
push eax
call dword ptr [ecx + 0C4h]
xor edx, edx
pop ebx
test eax, eax
setge dl
pop edi
mov eax, edx
pop esi
ret
db 090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
