.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _Z11RenderBeginP8RwRasterP11RwMatrixTagj:near
extern _Z12RenderAddTrifffffffffffffffiiiiiiiiiiii:near
extern _Z20RwV3dTransformPointsP5RwV3dPKS_iPK11RwMatrixTag:near
extern _Z9RenderEndv:near
public sub_59e480
public loc_59e4af
public loc_59e4b1
public loc_59e4c0
public loc_59e4c2
public loc_59e4dd
public loc_59e4fc
public loc_59e515
public loc_59e543
public loc_59e54e
public loc_59e559
public loc_59e5f1
public loc_59e60f
public loc_59e610
.text segment byte public use32 'CODE'
sub_59e480:
mov al, byte ptr [esp + 4]
sub esp, 02Ch
push esi
mov esi, ecx
cmp al, byte ptr [esi + 3]
jne near ptr loc_59e610
mov eax, dword ptr [esi + 4]
push ebp
xor ebp, ebp
cmp eax, ebp
jle near ptr loc_59e60f
push ebx
mov dword ptr [esp + 03Ch], ebp
mov dword ptr [esp + 010h], ebp
push edi
xor ebx, ebx
jmp short loc_59e4b1
loc_59e4af:
xor ebp, ebp
loc_59e4b1:
mov ecx, dword ptr [esi + 8]
mov eax, dword ptr [ebx + ecx*1 + 054h]
cmp eax, ebp
je short loc_59e4c0
mov edi, dword ptr [eax]
jmp short loc_59e4c2
loc_59e4c0:
xor edi, edi
loc_59e4c2:
cmp dword ptr [esp + 040h], edi
je short loc_59e4dd
call near ptr _Z9RenderEndv
push 1
push ebp
push edi
mov dword ptr [esp + 04Ch], edi
call near ptr _Z11RenderBeginP8RwRasterP11RwMatrixTagj
add esp, 0Ch
loc_59e4dd:
cmp edi, ebp
jne short loc_59e4fc
cmp dword ptr [esp + 040h], ebp
jne short loc_59e4fc
call near ptr _Z9RenderEndv
push 1
push ebp
push ebp
mov dword ptr [esp + 04Ch], ebp
call near ptr _Z11RenderBeginP8RwRasterP11RwMatrixTagj
add esp, 0Ch
loc_59e4fc:
mov edx, dword ptr [esi + 8]
movzx eax, word ptr [ebx + edx*1 + 04Eh]
test eax, eax
lea ebp, [ebx + edx*1]
jle near ptr loc_59e5f1
xor edi, edi
mov dword ptr [esp + 010h], eax
loc_59e515:
mov eax, dword ptr [esi + 8]
mov ecx, dword ptr [ebx + eax*1 + 050h]
push ebp
push 3
add ecx, edi
push ecx
lea edx, [esp + 024h]
push edx
call near ptr _Z20RwV3dTransformPointsP5RwV3dPKS_iPK11RwMatrixTag
mov al, byte ptr [esi]
add esp, 010h
test al, al
je short loc_59e543
mov eax, dword ptr [esi + 8]
mov ecx, dword ptr [eax + ebx*1 + 070h]
add eax, ebx
shl ecx, 3
jmp short loc_59e54e
loc_59e543:
mov ecx, dword ptr [esi + 8]
lea eax, [ebx + ecx*1]
mov ecx, dword ptr [eax + 070h]
shl ecx, 1
loc_59e54e:
cmp ecx, 0FFh
jle short loc_59e559
or cl, 0FFh
loc_59e559:
mov edx, dword ptr [eax + 050h]
lea eax, [edx + edi*1]
movzx edx, byte ptr [eax + 046h]
movzx ecx, cl
push ecx
push edx
movzx edx, byte ptr [eax + 045h]
push edx
movzx edx, byte ptr [eax + 044h]
push edx
movzx edx, byte ptr [eax + 042h]
push ecx
push edx
movzx edx, byte ptr [eax + 041h]
push edx
movzx edx, byte ptr [eax + 040h]
push edx
movzx edx, byte ptr [eax + 03Dh]
push ecx
movzx ecx, byte ptr [eax + 03Eh]
push ecx
movzx ecx, byte ptr [eax + 03Ch]
push edx
mov edx, dword ptr [eax + 038h]
push ecx
mov ecx, dword ptr [eax + 034h]
push edx
mov edx, dword ptr [eax + 030h]
push ecx
mov ecx, dword ptr [eax + 02Ch]
push edx
mov edx, dword ptr [eax + 028h]
mov eax, dword ptr [eax + 024h]
push ecx
mov ecx, dword ptr [esp + 078h]
push edx
mov edx, dword ptr [esp + 078h]
push eax
mov eax, dword ptr [esp + 078h]
push ecx
mov ecx, dword ptr [esp + 078h]
push edx
mov edx, dword ptr [esp + 078h]
push eax
mov eax, dword ptr [esp + 078h]
push ecx
mov ecx, dword ptr [esp + 078h]
push edx
mov edx, dword ptr [esp + 078h]
push eax
mov eax, dword ptr [esp + 078h]
push ecx
push edx
push eax
call near ptr _Z12RenderAddTrifffffffffffffffiiiiiiiiiiii
mov eax, dword ptr [esp + 07Ch]
add esp, 06Ch
add edi, 048h
dec eax
mov dword ptr [esp + 010h], eax
jne near ptr loc_59e515
loc_59e5f1:
mov eax, dword ptr [esp + 014h]
mov ecx, dword ptr [esi + 4]
inc eax
add ebx, 074h
cmp eax, ecx
mov dword ptr [esp + 014h], eax
jl near ptr loc_59e4af
pop edi
pop ebx
call near ptr _Z9RenderEndv
loc_59e60f:
pop ebp
loc_59e610:
pop esi
add esp, 02Ch
ret 4
db 090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
