.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern __getptd:near
extern _malloc:near
extern unk_8e3b98:byte
extern unk_8e3bcc:byte
extern unk_c9b078:byte
public _gmtime
public loc_835cc5
public loc_835cdf
public loc_835ce2
public loc_835d1e
public loc_835d21
public loc_835d47
public loc_835d54
public loc_835d5a
public loc_835dab
.text segment byte public use32 'CODE'
_gmtime:
mov eax, dword ptr [esp + 4]
push ebx
push esi
mov esi, dword ptr [eax]
push edi
xor ebx, ebx
call near ptr __getptd
test esi, esi
mov edi, eax
jge short loc_835cc5
xor eax, eax
jmp near ptr loc_835dab
loc_835cc5:
cmp dword ptr [edi + 044h], 0
jne short loc_835cdf
push 024h
call near ptr _malloc
test eax, eax
pop ecx
mov dword ptr [edi + 044h], eax
mov ecx, offset unk_c9b078
je short loc_835ce2
loc_835cdf:
mov ecx, dword ptr [edi + 044h]
loc_835ce2:
mov eax, esi
cdq
mov edi, 07861F80h
idiv edi
mov edx, eax
imul edx, edx, 0F879E080h
add esi, edx
lea edx, [eax*4 + 046h]
mov eax, 01E13380h
cmp esi, eax
jl short loc_835d21
sub esi, eax
inc edx
cmp esi, eax
jl short loc_835d21
sub esi, eax
mov eax, 01E28500h
inc edx
cmp esi, eax
jl short loc_835d1e
inc edx
sub esi, eax
jmp short loc_835d21
loc_835d1e:
xor ebx, ebx
inc ebx
loc_835d21:
mov eax, esi
mov dword ptr [ecx + 014h], edx
cdq
mov edi, 015180h
idiv edi
mov edi, offset unk_8e3b98
mov dword ptr [ecx + 01Ch], eax
imul eax, eax, 0FFFEAE80h
add esi, eax
test ebx, ebx
jne short loc_835d47
mov edi, offset unk_8e3bcc
loc_835d47:
mov eax, dword ptr [ecx + 01Ch]
xor edx, edx
inc edx
cmp dword ptr [edi + 4], eax
jge short loc_835d5a
mov ebx, eax
loc_835d54:
inc edx
cmp dword ptr [edi + edx*4], ebx
jl short loc_835d54
loc_835d5a:
dec edx
mov dword ptr [ecx + 010h], edx
sub eax, dword ptr [edi + edx*4]
mov edi, 015180h
mov dword ptr [ecx + 0Ch], eax
mov eax, dword ptr [esp + 010h]
mov eax, dword ptr [eax]
cdq
idiv edi
push 7
pop edi
push 03Ch
add eax, 4
cdq
idiv edi
mov eax, esi
mov edi, 0E10h
mov dword ptr [ecx + 018h], edx
cdq
idiv edi
pop edi
mov dword ptr [ecx + 8], eax
imul eax, eax, 0FFFFF1F0h
add esi, eax
mov eax, esi
cdq
idiv edi
mov dword ptr [ecx + 4], eax
imul eax, eax, 03Ch
sub esi, eax
and dword ptr [ecx + 020h], 0
mov dword ptr [ecx], esi
mov eax, ecx
loc_835dab:
pop edi
pop esi
pop ebx
ret
.text ends
end
