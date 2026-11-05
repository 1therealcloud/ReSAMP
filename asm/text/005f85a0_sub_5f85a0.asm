.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public sub_5f85a0
public loc_5f85b3
public loc_5f85c2
public loc_5f85c9
public loc_5f85d4
public loc_5f85e3
public loc_5f85ea
public loc_5f85f8
public loc_5f860b
public loc_5f8612
.text segment byte public use32 'CODE'
sub_5f85a0:
push ebx
mov ebx, dword ptr [esp + 8]
push esi
push edi
lea edi, [ecx + 014Ch]
xor eax, eax
xor edx, edx
mov esi, edi
loc_5f85b3:
cmp dword ptr [esi], ebx
je short loc_5f85c2
inc edx
add esi, 014h
cmp edx, 8
jl short loc_5f85b3
jmp short loc_5f85c9
loc_5f85c2:
lea eax, [edx + edx*4]
mov eax, dword ptr [edi + eax*4 + 4]
loc_5f85c9:
test eax, eax
jne short loc_5f8612
lea edi, [ecx + 0Ch]
xor edx, edx
mov esi, edi
loc_5f85d4:
cmp dword ptr [esi], ebx
je short loc_5f85e3
inc edx
add esi, 014h
cmp edx, 8
jl short loc_5f85d4
jmp short loc_5f85ea
loc_5f85e3:
lea edx, [edx + edx*4]
mov eax, dword ptr [edi + edx*4 + 4]
loc_5f85ea:
test eax, eax
jne short loc_5f8612
lea esi, [ecx + 01ECh]
xor ecx, ecx
mov edx, esi
loc_5f85f8:
cmp dword ptr [edx], ebx
je short loc_5f860b
inc ecx
add edx, 014h
cmp ecx, 8
jl short loc_5f85f8
pop edi
pop esi
pop ebx
ret 4
loc_5f860b:
lea eax, [ecx + ecx*4]
mov eax, dword ptr [esi + eax*4 + 4]
loc_5f8612:
pop edi
pop esi
pop ebx
ret 4
db 090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
