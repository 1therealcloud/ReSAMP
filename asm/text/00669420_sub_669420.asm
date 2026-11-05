.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public sub_669420
public loc_66942b
public loc_669448
public loc_669466
public loc_66946c
public loc_66947d
public loc_669497
.text segment byte public use32 'CODE'
sub_669420:
mov edx, dword ptr [ecx + 020h]
push esi
mov esi, dword ptr [edx]
cmp esi, 1
jne short loc_669448
loc_66942b:
mov eax, dword ptr [esp + 8]
add edx, 4
mov esi, dword ptr [edx]
mov ecx, eax
mov dword ptr [ecx], esi
mov esi, dword ptr [edx + 4]
mov dword ptr [ecx + 4], esi
mov edx, dword ptr [edx + 8]
mov dword ptr [ecx + 8], edx
pop esi
ret 8
loc_669448:
mov eax, dword ptr [ecx + 0Ch]
test eax, eax
jl short loc_669497
cmp eax, 2
jle short loc_66946c
cmp eax, 3
jne short loc_669497
mov ecx, dword ptr [ecx + 024h]
lea eax, [ecx + 1]
cmp eax, esi
je short loc_66942b
lea eax, [ecx + ecx*2]
loc_669466:
lea ecx, [edx + eax*4 + 010h]
jmp short loc_66947d
loc_66946c:
mov eax, dword ptr [ecx + 024h]
lea ecx, [eax + 1]
cmp ecx, esi
lea eax, [eax + eax*2]
jl short loc_669466
lea ecx, [edx + eax*4 - 8]
loc_66947d:
mov esi, dword ptr [ecx]
mov eax, dword ptr [esp + 8]
mov edx, eax
mov dword ptr [edx], esi
mov esi, dword ptr [ecx + 4]
mov dword ptr [edx + 4], esi
mov ecx, dword ptr [ecx + 8]
mov dword ptr [edx + 8], ecx
pop esi
ret 8
loc_669497:
mov eax, dword ptr [esp + 8]
mov dword ptr [eax], 0
mov dword ptr [eax + 4], 0
mov dword ptr [eax + 8], 0
pop esi
ret 8
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
