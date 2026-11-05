.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public sub_681850
public loc_681856
public loc_681863
public loc_681878
public loc_681884
.text segment byte public use32 'CODE'
sub_681850:
push esi
push edi
mov edi, ecx
xor esi, esi
loc_681856:
mov ecx, dword ptr [edi + esi*4]
test ecx, ecx
je short loc_681863
mov eax, dword ptr [ecx]
push 1
call dword ptr [eax]
loc_681863:
mov dword ptr [edi + esi*4], 0
inc esi
cmp esi, 5
jl short loc_681856
lea esi, [edi + 014h]
mov edi, 6
loc_681878:
mov ecx, dword ptr [esi]
test ecx, ecx
je short loc_681884
mov edx, dword ptr [ecx]
push 1
call dword ptr [edx]
loc_681884:
mov dword ptr [esi], 0
add esi, 4
dec edi
jne short loc_681878
pop edi
pop esi
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
