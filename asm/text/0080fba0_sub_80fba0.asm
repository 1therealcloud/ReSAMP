.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public sub_80fba0
public loc_80fbb0
public loc_80fbb4
public loc_80fbba
public loc_80fbc7
public loc_80fbd3
public loc_80fbdb
public loc_80fbe2
public loc_80fbe4
public loc_80fbf1
public loc_80fc01
public loc_80fc1d
.text segment byte public use32 'CODE'
sub_80fba0:
mov eax, dword ptr [esp + 8]
push ebx
push ebp
xor ebp, ebp
mov ebx, dword ptr [eax]
test ebx, ebx
je short loc_80fc1d
push esi
push edi
loc_80fbb0:
xor edx, edx
mov ecx, ebx
loc_80fbb4:
mov eax, dword ptr [ecx]
test eax, eax
je short loc_80fbc7
loc_80fbba:
mov esi, dword ptr [eax + 014h]
mov eax, dword ptr [eax + 010h]
or edx, dword ptr [esi + 8]
test eax, eax
jne short loc_80fbba
loc_80fbc7:
mov ecx, dword ptr [ecx + 4]
test ecx, ecx
jne short loc_80fbb4
test dl, 1
je short loc_80fbdb
loc_80fbd3:
shr edx, 1
inc ecx
test dl, 1
jne short loc_80fbd3
loc_80fbdb:
cmp ecx, ebp
jb short loc_80fbe2
lea ebp, [ecx + 1]
loc_80fbe2:
mov edi, ebx
loc_80fbe4:
mov eax, dword ptr [edi]
test eax, eax
je short loc_80fc01
mov esi, 1
shl esi, cl
loc_80fbf1:
mov edx, dword ptr [eax + 014h]
mov dword ptr [eax + 01Ch], ecx
or dword ptr [edx + 8], esi
mov eax, dword ptr [eax + 010h]
test eax, eax
jne short loc_80fbf1
loc_80fc01:
mov edi, dword ptr [edi + 4]
test edi, edi
jne short loc_80fbe4
mov ebx, dword ptr [ebx + 8]
test ebx, ebx
jne short loc_80fbb0
mov ecx, dword ptr [esp + 014h]
pop edi
pop esi
xor eax, eax
mov dword ptr [ecx + 0Ch], ebp
pop ebp
pop ebx
ret
loc_80fc1d:
mov edx, dword ptr [esp + 0Ch]
xor eax, eax
mov dword ptr [edx + 0Ch], ebp
pop ebp
pop ebx
ret
db 090h,090h,090h,090h,090h,090h,090h
.text ends
end
