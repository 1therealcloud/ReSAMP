.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_858c54:byte
extern unk_8595f0:byte
extern unk_8599d0:byte
public _sub_72EB70
public loc_72eb8b
public loc_72eb9b
public loc_72eba6
public loc_72ebad
public loc_72ebcf
public loc_72ebe1
public loc_72ebf6
public loc_72ebfe
.text segment byte public use32 'CODE'
_sub_72EB70:
mov edx, dword ptr [esp + 4]
mov eax, dword ptr [edx - 010h]
push ebx
mov bl, byte ptr [eax + edx*1 + 4]
test bl, bl
push esi
push edi
mov esi, eax
jne short loc_72eb8b
mov edi, dword ptr [eax + edx*1]
lea esi, [esi + edi*1 + 010h]
loc_72eb8b:
mov edx, dword ptr [edx - 4]
mov bl, byte ptr [edx + 4]
test bl, bl
jne short loc_72eb9b
mov edx, dword ptr [edx]
lea esi, [esi + edx*1 + 010h]
loc_72eb9b:
cmp esi, eax
je short loc_72ebfe
mov edx, dword ptr [ecx + 018h]
cmp dword ptr [edx], eax
jae short loc_72ebad
loc_72eba6:
mov edx, dword ptr [edx + 010h]
cmp dword ptr [edx], eax
jb short loc_72eba6
loc_72ebad:
mov edi, dword ptr [edx]
add esi, -010h
cmp edi, esi
jae short loc_72ebfe
mov bl, byte ptr [ecx + 03Ch]
test bl, bl
je short loc_72ebf6
test edi, edi
mov dword ptr [esp + 010h], edi
fild dword ptr [esp + 010h]
jge short loc_72ebcf
fadd dword ptr ds:[unk_858c54]
loc_72ebcf:
test eax, eax
mov dword ptr [esp + 010h], eax
fild dword ptr [esp + 010h]
jge short loc_72ebe1
fadd dword ptr ds:[unk_858c54]
loc_72ebe1:
fmul dword ptr ds:[unk_8595f0]
fadd dword ptr ds:[unk_8599d0]
fcompp
fnstsw ax
test ah, 041h
jne short loc_72ebfe
loc_72ebf6:
pop edi
pop esi
mov eax, edx
pop ebx
ret 4
loc_72ebfe:
pop edi
pop esi
xor eax, eax
pop ebx
ret 4
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
