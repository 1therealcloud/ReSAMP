.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _RxLockedPipeSetEntryPoint
public loc_8070c2
.text segment byte public use32 'CODE'
_RxLockedPipeSetEntryPoint:
push ebx
mov ebx, dword ptr [esp + 8]
test ebx, ebx
push edi
je short loc_8070c2
cmp dword ptr [ebx], 0
je short loc_8070c2
mov edi, dword ptr [esp + 010h]
test edi, edi
je short loc_8070c2
cmp dword ptr [edi], 0
je short loc_8070c2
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
jne short loc_8070c2
cmp edx, dword ptr [ebx + 4]
jae short loc_8070c2
cmp edx, -1
je short loc_8070c2
mov dword ptr [ebx + 028h], edx
mov eax, ebx
pop edi
pop ebx
ret
loc_8070c2:
pop edi
xor eax, eax
pop ebx
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
