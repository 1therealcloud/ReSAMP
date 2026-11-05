.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN7CKeyGen15GetUppercaseKeyEPKc:near
public sub_4ce040
public loc_4ce061
public loc_4ce06f
public loc_4ce077
.text segment byte public use32 'CODE'
sub_4ce040:
mov eax, dword ptr [esp + 4]
push ebx
push esi
push edi
push eax
mov edi, ecx
call near ptr _ZN7CKeyGen15GetUppercaseKeyEPKc
mov esi, dword ptr [edi + 8]
add esp, 4
xor ecx, ecx
test esi, esi
jle short loc_4ce06f
mov edi, dword ptr [edi + 4]
lea edx, [edi + 010h]
loc_4ce061:
mov ebx, dword ptr [edx]
cmp dword ptr [ebx], eax
je short loc_4ce077
inc ecx
add edx, 014h
cmp ecx, esi
jl short loc_4ce061
loc_4ce06f:
pop edi
pop esi
xor eax, eax
pop ebx
ret 4
loc_4ce077:
lea ecx, [ecx + ecx*4]
lea eax, [edi + ecx*4]
pop edi
pop esi
pop ebx
ret 4
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
