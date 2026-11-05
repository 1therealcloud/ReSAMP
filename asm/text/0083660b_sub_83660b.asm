.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern sub_82aad4:near
extern sub_8363d3:near
extern unk_8e31bc:byte
extern unk_8e3c00:byte
extern unk_8e3d60:byte
public sub_83660b
public loc_836639
public loc_836644
public loc_83664b
public loc_836675
public loc_836682
public loc_836689
.text segment byte public use32 'CODE'
sub_83660b:
push ebp
mov ebp, esp
sub esp, 010h
mov eax, dword ptr ds:[unk_8e31bc]
xor eax, dword ptr [ebp + 4]
push ebx
mov ebx, offset unk_8e3c00
xor ecx, ecx
sub ebx, 060h
cmp dword ptr [ebp + 0Ch], ecx
mov dword ptr [ebp - 4], eax
je short loc_836689
jge short loc_836639
neg dword ptr [ebp + 0Ch]
mov ebx, offset unk_8e3d60
sub ebx, 060h
loc_836639:
cmp dword ptr [ebp + 010h], ecx
jne short loc_836644
mov eax, dword ptr [ebp + 8]
mov word ptr [eax], cx
loc_836644:
cmp dword ptr [ebp + 0Ch], ecx
je short loc_836689
push esi
push edi
loc_83664b:
mov eax, dword ptr [ebp + 0Ch]
sar dword ptr [ebp + 0Ch], 3
and eax, 7
add ebx, 054h
cmp eax, ecx
je short loc_836682
lea eax, [eax + eax*2]
lea esi, [ebx + eax*4]
cmp word ptr [esi], 08000h
jb short loc_836675
lea edi, [ebp - 010h]
movsd
movsd
movsd
dec dword ptr [ebp - 0Eh]
lea esi, [ebp - 010h]
loc_836675:
push esi
push dword ptr [ebp + 8]
call near ptr sub_8363d3
pop ecx
pop ecx
xor ecx, ecx
loc_836682:
cmp dword ptr [ebp + 0Ch], ecx
jne short loc_83664b
pop edi
pop esi
loc_836689:
mov ecx, dword ptr [ebp - 4]
xor ecx, dword ptr [ebp + 4]
pop ebx
call near ptr sub_82aad4
leave
ret
.text ends
end
