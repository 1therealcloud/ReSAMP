.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _RxLockedPipeAddPath
public loc_807162
.text segment byte public use32 'CODE'
_RxLockedPipeAddPath:
push ebx
mov ebx, dword ptr [esp + 8]
push ebp
push edi
test ebx, ebx
je short loc_807162
cmp dword ptr [ebx], 0
je short loc_807162
mov ebp, dword ptr [esp + 014h]
test ebp, ebp
je short loc_807162
cmp dword ptr [ebp], -1
jne short loc_807162
mov edi, dword ptr [esp + 018h]
test edi, edi
je short loc_807162
cmp dword ptr [edi], 0
je short loc_807162
push esi
mov esi, dword ptr [ebx + 8]
mov ecx, edi
mov eax, 066666667h
sub ecx, esi
imul ecx
sar edx, 4
mov eax, edx
shr eax, 01Fh
add edx, eax
lea ecx, [edx + edx*4]
lea eax, [esi + ecx*8]
pop esi
cmp eax, edi
jne short loc_807162
cmp edx, dword ptr [ebx + 4]
jae short loc_807162
cmp edx, -1
je short loc_807162
mov dword ptr [ebp], edx
pop edi
mov eax, ebx
pop ebp
pop ebx
ret
loc_807162:
pop edi
pop ebp
xor eax, eax
pop ebx
ret
db 090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
