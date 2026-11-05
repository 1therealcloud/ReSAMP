.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern sub_77f21d:near
public sub_78068d
public loc_7806a3
public loc_7806d3
public loc_7806dd
public loc_7806e3
public loc_7806ea
public loc_780717
public loc_78074c
public loc_780754
public loc_78077a
public loc_7807a5
public loc_7807a9
public loc_7807be
public loc_7807c0
public loc_7807c2
.text segment byte public use32 'CODE'
sub_78068d:
push ebp
mov ebp, esp
push ecx
push ebx
mov ebx, dword ptr [ebp + 0Ch]
test ebx, ebx
jne short loc_7806a3
mov eax, 08876086Ch
jmp near ptr loc_7807c2
loc_7806a3:
push esi
push edi
mov edi, dword ptr [ebp + 8]
lea eax, [ebp - 4]
push eax
mov ecx, edi
call near ptr sub_77f21d
test eax, eax
jl near ptr loc_7807c0
mov edx, dword ptr [ebp - 4]
mov eax, dword ptr [edx + 8]
mov ecx, 0FFFF0000h
and eax, ecx
cmp eax, 0FFFE0000h
je short loc_7806e3
cmp eax, ecx
je short loc_7806dd
loc_7806d3:
mov eax, 088760B59h
jmp near ptr loc_7807c0
loc_7806dd:
and dword ptr [ebp + 0Ch], 0
jmp short loc_7806ea
loc_7806e3:
mov dword ptr [ebp + 0Ch], 1
loc_7806ea:
mov ecx, dword ptr [edx + 0Ch]
test ecx, ecx
je near ptr loc_7807be
mov edx, dword ptr [edx + 010h]
lea eax, [ecx + ecx*4]
lea eax, [edx + eax*4]
cmp eax, dword ptr [edi + 8]
ja short loc_7806d3
mov eax, dword ptr [edi + 0Ch]
and dword ptr [ebp + 8], 0
add eax, edx
test ecx, ecx
jbe near ptr loc_7807be
lea esi, [eax + 8]
loc_780717:
mov eax, dword ptr [esi + 8]
test eax, eax
je near ptr loc_7807a9
mov cx, word ptr [esi - 4]
cmp cx, 2
jne short loc_780754
movzx edx, word ptr [esi]
mov ecx, dword ptr [ebx]
push edx
mov edx, dword ptr [edi + 0Ch]
add edx, eax
cmp dword ptr [ebp + 0Ch], 0
movzx eax, word ptr [esi - 2]
push edx
push eax
push ebx
je short loc_78074c
call dword ptr [ecx + 0178h]
jmp short loc_7807a5
loc_78074c:
call dword ptr [ecx + 01B4h]
jmp short loc_7807a5
loc_780754:
cmp cx, 1
jne short loc_78077a
cmp dword ptr [ebp + 0Ch], 0
je short loc_78077a
movzx edx, word ptr [esi]
mov ecx, dword ptr [ebx]
push edx
mov edx, dword ptr [edi + 0Ch]
add edx, eax
movzx eax, word ptr [esi - 2]
push edx
push eax
push ebx
call dword ptr [ecx + 0180h]
jmp short loc_7807a5
loc_78077a:
test cx, cx
jne near ptr loc_7806d3
cmp dword ptr [ebp + 0Ch], 0
je near ptr loc_7806d3
movzx edx, word ptr [esi]
mov ecx, dword ptr [ebx]
push edx
mov edx, dword ptr [edi + 0Ch]
add edx, eax
movzx eax, word ptr [esi - 2]
push edx
push eax
push ebx
call dword ptr [ecx + 0188h]
loc_7807a5:
test eax, eax
jl short loc_7807c0
loc_7807a9:
inc dword ptr [ebp + 8]
mov eax, dword ptr [ebp - 4]
mov ecx, dword ptr [ebp + 8]
add esi, 014h
cmp ecx, dword ptr [eax + 0Ch]
jb near ptr loc_780717
loc_7807be:
xor eax, eax
loc_7807c0:
pop edi
pop esi
loc_7807c2:
pop ebx
leave
ret 8
.text ends
end
