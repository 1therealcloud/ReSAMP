.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern ___crtGetStringTypeA:near
extern __imp__GetCPInfo@8:byte
extern _free:near
extern _malloc:near
extern sub_82aad4:near
extern sub_835996:near
extern unk_88c3fa:byte
extern unk_8e31bc:byte
extern unk_8e3780:byte
extern unk_8e37d0:byte
extern unk_c9af30:byte
extern unk_c9af40:byte
extern unk_c9af58:byte
extern unk_c9c2c0:byte
extern unk_c9c2c4:byte
public sub_830380
public loc_8303d0
public loc_830419
public loc_83045f
public loc_83046e
public loc_830478
public loc_830483
public loc_8304b4
public loc_8304c9
public loc_8304db
public loc_8304e2
public loc_8304f6
public loc_830505
public loc_830508
public loc_83051d
public loc_830535
.text segment byte public use32 'CODE'
sub_830380:
push ebp
mov ebp, esp
sub esp, 024h
mov eax, dword ptr ds:[unk_8e31bc]
xor eax, dword ptr [ebp + 4]
push ebx
xor ebx, ebx
cmp dword ptr ds:[unk_c9af30], ebx
mov dword ptr [ebp - 4], eax
mov dword ptr [ebp - 8], ebx
je near ptr loc_83051d
cmp dword ptr ds:[unk_c9af40], ebx
push esi
push edi
jne short loc_8303d0
movzx eax, word ptr ds:[unk_c9af58]
push offset unk_c9af40
push 01004h
push eax
push ebx
call near ptr sub_835996
add esp, 010h
test eax, eax
jne near ptr loc_830505
loc_8303d0:
push 4
call near ptr _malloc
mov esi, eax
mov dword ptr [ebp - 010h], esi
mov dword ptr [esp], 0202h
call near ptr _malloc
mov edi, eax
mov dword ptr [ebp - 0Ch], edi
mov dword ptr [esp], 0101h
call near ptr _malloc
cmp esi, ebx
pop ecx
mov dword ptr [ebp - 8], eax
je near ptr loc_830508
cmp edi, ebx
je near ptr loc_830508
cmp eax, ebx
je near ptr loc_830508
mov dword ptr [esi], ebx
xor eax, eax
loc_830419:
mov ecx, dword ptr [ebp - 8]
mov byte ptr [eax + ecx*1], al
inc eax
cmp eax, 0100h
jl short loc_830419
lea eax, [ebp - 024h]
push eax
push dword ptr ds:[unk_c9af40]
call dword ptr ds:[__imp__GetCPInfo@8]
test eax, eax
je near ptr loc_830508
cmp dword ptr [ebp - 024h], 5
ja near ptr loc_830508
movzx eax, word ptr [ebp - 024h]
cmp eax, 1
mov dword ptr ds:[unk_8e37d0], eax
jle short loc_830483
cmp byte ptr [ebp - 01Eh], bl
je short loc_830483
lea eax, [ebp - 01Dh]
loc_83045f:
mov dl, byte ptr [eax]
db 03Ah,0D3h ; cmp dl, bl
je short loc_830483
movzx ecx, byte ptr [eax - 1]
movzx edx, dl
jmp short loc_830478
loc_83046e:
mov edx, dword ptr [ebp - 8]
mov byte ptr [ecx + edx*1], bl
movzx edx, byte ptr [eax]
inc ecx
loc_830478:
cmp ecx, edx
jle short loc_83046e
inc eax
inc eax
cmp byte ptr [eax - 1], bl
jne short loc_83045f
loc_830483:
push ebx
push ebx
push ebx
lea esi, [edi + 2]
push esi
push 0100h
push dword ptr [ebp - 8]
push 1
call near ptr ___crtGetStringTypeA
add esp, 01Ch
test eax, eax
je short loc_830508
mov word ptr [edi], bx
cmp dword ptr ds:[unk_8e37d0], 1
jle short loc_8304e2
cmp byte ptr [ebp - 01Eh], bl
je short loc_8304e2
lea eax, [ebp - 01Dh]
loc_8304b4:
mov dl, byte ptr [eax]
db 03Ah,0D3h ; cmp dl, bl
je short loc_8304e2
movzx ecx, byte ptr [eax - 1]
movzx edx, dl
cmp ecx, edx
jg short loc_8304db
lea edx, [edi + ecx*2 + 2]
loc_8304c9:
mov word ptr [edx], 08000h
movzx edi, byte ptr [eax]
inc ecx
inc edx
inc edx
cmp ecx, edi
jle short loc_8304c9
mov edi, dword ptr [ebp - 0Ch]
loc_8304db:
inc eax
inc eax
cmp byte ptr [eax - 1], bl
jne short loc_8304b4
loc_8304e2:
mov eax, dword ptr [ebp - 010h]
mov dword ptr ds:[unk_8e3780], esi
mov dword ptr ds:[unk_c9c2c4], eax
mov dword ptr ds:[unk_c9c2c0], edi
loc_8304f6:
push dword ptr [ebp - 8]
call near ptr _free
pop ecx
pop edi
mov eax, ebx
pop esi
jmp short loc_830535
loc_830505:
mov edi, dword ptr [ebp - 0Ch]
loc_830508:
push dword ptr [ebp - 010h]
call near ptr _free
push edi
call near ptr _free
pop ecx
xor ebx, ebx
pop ecx
inc ebx
jmp short loc_8304f6
loc_83051d:
mov dword ptr ds:[unk_8e3780], offset unk_88c3fa
mov dword ptr ds:[unk_c9c2c4], ebx
mov dword ptr ds:[unk_c9c2c0], ebx
xor eax, eax
loc_830535:
mov ecx, dword ptr [ebp - 4]
xor ecx, dword ptr [ebp + 4]
pop ebx
call near ptr sub_82aad4
leave
ret
mov eax, dword ptr ds:[unk_8e37d0]
ret
.text ends
end
