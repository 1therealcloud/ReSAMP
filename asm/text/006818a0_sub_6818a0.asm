.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public sub_6818a0
public loc_6818a7
public loc_6818cc
public loc_6818d3
public loc_6818e1
public loc_681904
public loc_68190a
.text segment byte public use32 'CODE'
sub_6818a0:
push ebx
push esi
push edi
mov edi, ecx
xor esi, esi
loc_6818a7:
mov ecx, dword ptr [edi + esi*4]
test ecx, ecx
je short loc_6818d3
mov edx, dword ptr [edi + 02Ch]
mov eax, dword ptr [ecx]
push 0
push 2
push edx
call dword ptr [eax + 018h]
test al, al
je short loc_6818d3
mov ecx, dword ptr [edi + esi*4]
test ecx, ecx
je short loc_6818cc
mov eax, dword ptr [ecx]
push 1
call dword ptr [eax]
loc_6818cc:
mov dword ptr [edi + esi*4], 0
loc_6818d3:
inc esi
cmp esi, 5
jl short loc_6818a7
lea esi, [edi + 014h]
mov ebx, 6
loc_6818e1:
mov ecx, dword ptr [esi]
test ecx, ecx
je short loc_68190a
mov eax, dword ptr [edi + 02Ch]
mov edx, dword ptr [ecx]
push 0
push 2
push eax
call dword ptr [edx + 018h]
test al, al
je short loc_68190a
mov ecx, dword ptr [esi]
test ecx, ecx
je short loc_681904
mov edx, dword ptr [ecx]
push 1
call dword ptr [edx]
loc_681904:
mov dword ptr [esi], 0
loc_68190a:
add esi, 4
dec ebx
jne short loc_6818e1
pop edi
pop esi
pop ebx
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
