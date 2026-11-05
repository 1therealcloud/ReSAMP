.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _D3DXFindShaderComment@16:near
public _D3DXGetShaderSamplers@12
public loc_765eb2
public loc_765ed4
public loc_765edb
public loc_765f1f
public loc_765f3e
public loc_765f47
public loc_765f4d
public loc_765f4f
.text segment byte public use32 'CODE'
_D3DXGetShaderSamplers@12:
push ebp
mov ebp, esp
push ecx
push ebx
mov ebx, dword ptr [ebp + 010h]
test ebx, ebx
push esi
push edi
je short loc_765eb2
and dword ptr [ebx], 0
loc_765eb2:
mov edx, dword ptr [ebp + 8]
mov eax, dword ptr [edx]
mov ecx, 0FFFF0000h
and eax, ecx
cmp eax, 046580000h
je near ptr loc_765f4d
cmp eax, 0FFFE0000h
je short loc_765f4d
cmp eax, ecx
je short loc_765edb
loc_765ed4:
mov eax, 088760B59h
jmp short loc_765f4f
loc_765edb:
and dword ptr [ebp - 4], 0
lea eax, [ebp + 8]
push eax
lea eax, [ebp - 4]
push eax
push 042415443h
push edx
call near ptr _D3DXFindShaderComment@16
test eax, eax
jl short loc_765f4f
mov ecx, dword ptr [ebp - 4]
test ecx, ecx
je short loc_765f4d
cmp dword ptr [ebp + 8], 014h
jb short loc_765ed4
mov eax, dword ptr [ecx + 0Ch]
mov edx, dword ptr [ecx + 010h]
lea esi, [eax + eax*4 + 5]
shl esi, 2
add edx, ecx
cmp dword ptr [ebp + 8], esi
jb short loc_765ed4
xor esi, esi
xor edi, edi
test eax, eax
jbe short loc_765f47
loc_765f1f:
cmp word ptr [edx + 4], 3
jne short loc_765f3e
mov eax, dword ptr [edx]
cmp dword ptr [ebp + 8], eax
jbe short loc_765ed4
cmp esi, 010h
je short loc_765ed4
mov ebx, dword ptr [ebp + 0Ch]
add eax, ecx
mov dword ptr [ebx + esi*4], eax
mov ebx, dword ptr [ebp + 010h]
inc esi
loc_765f3e:
inc edi
add edx, 014h
cmp edi, dword ptr [ecx + 0Ch]
jb short loc_765f1f
loc_765f47:
test ebx, ebx
je short loc_765f4d
mov dword ptr [ebx], esi
loc_765f4d:
xor eax, eax
loc_765f4f:
pop edi
pop esi
pop ebx
leave
ret 0Ch
.text ends
end
