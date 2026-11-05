.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _Znwj:near
extern sub_7851ab:near
extern sub_785202:near
extern sub_7854e4:near
public sub_7a6f5a
public loc_7a6f83
public loc_7a6f96
public loc_7a6faa
public loc_7a6fad
public loc_7a6fd9
public loc_7a6fef
public loc_7a6ff1
public loc_7a7037
public loc_7a7039
public loc_7a704c
public loc_7a707d
public loc_7a709f
public loc_7a70ae
public loc_7a70cb
public loc_7a70cd
.text segment byte public use32 'CODE'
sub_7a6f5a:
push ebp
mov ebp, esp
sub esp, 024h
push ebx
push esi
xor eax, eax
cmp eax, dword ptr [ebp + 010h]
push edi
mov esi, ecx
jae short loc_7a6fad
mov ecx, dword ptr [esi + 098h]
mov edi, dword ptr [ecx + 010h]
mov edx, dword ptr [esi + 014h]
mov edi, dword ptr [edi]
mov ecx, dword ptr [ecx + 8]
mov edi, dword ptr [edx + edi*4]
mov dword ptr [ebp - 4], ecx
loc_7a6f83:
mov ecx, dword ptr [ecx]
mov ecx, dword ptr [edx + ecx*4]
mov ebx, dword ptr [edi]
cmp ebx, dword ptr [ecx]
jne short loc_7a6f96
mov ebx, dword ptr [edi + 8]
cmp ebx, dword ptr [ecx + 8]
je short loc_7a6faa
loc_7a6f96:
mov ebx, dword ptr [ebp + 0Ch]
mov ecx, dword ptr [ebp - 4]
shl ebx, 2
inc eax
add ecx, ebx
cmp eax, dword ptr [ebp + 010h]
mov dword ptr [ebp - 4], ecx
jb short loc_7a6f83
loc_7a6faa:
cmp eax, dword ptr [ebp + 010h]
loc_7a6fad:
je near ptr loc_7a70cb
imul eax, dword ptr [ebp + 0Ch]
mov ecx, dword ptr [esi + 098h]
mov ecx, dword ptr [ecx + 8]
lea edx, [ecx + eax*4]
or eax, 0FFFFFFFFh
lea edi, [ebp - 014h]
stosd
stosd
stosd
xor ecx, ecx
xor ebx, ebx
cmp dword ptr [ebp + 0Ch], ecx
mov dword ptr [ebp + 010h], edx
stosd
jbe short loc_7a6fef
loc_7a6fd9:
mov eax, dword ptr [edx + ecx*4]
mov edi, dword ptr [esi + 014h]
mov edi, dword ptr [edi + eax*4]
mov edi, dword ptr [edi + 0Ch]
inc ecx
cmp ecx, dword ptr [ebp + 0Ch]
mov dword ptr [ebp + edi*4 - 014h], eax
jb short loc_7a6fd9
loc_7a6fef:
xor eax, eax
loc_7a6ff1:
xor ecx, ecx
cmp dword ptr [ebp + eax*4 - 014h], -1
setne cl
add ebx, ecx
inc eax
cmp eax, 4
jb short loc_7a6ff1
mov eax, dword ptr [esi]
push 0
push 0
push 4
lea ecx, [ebp - 024h]
push ecx
push dword ptr [esi + 094h]
mov ecx, esi
call dword ptr [eax + 06Ch]
test eax, eax
jl near ptr loc_7a70cd
push 038h
call near ptr _Znwj
test eax, eax
pop ecx
je short loc_7a7037
mov ecx, eax
call near ptr sub_7851ab
jmp short loc_7a7039
loc_7a7037:
xor eax, eax
loc_7a7039:
test eax, eax
mov edi, dword ptr [ebp + 8]
mov dword ptr [edi], eax
jne short loc_7a704c
mov eax, 08007000Eh
jmp near ptr loc_7a70cd
loc_7a704c:
push 0
push ebx
push ebx
and ebx, 0FFFFFFh
or ebx, 010000000h
push ebx
mov ecx, eax
call near ptr sub_785202
test eax, eax
jl short loc_7a70cd
push dword ptr [esi + 098h]
mov ecx, dword ptr [edi]
call near ptr sub_7854e4
test eax, eax
jl short loc_7a70cd
xor eax, eax
xor ecx, ecx
loc_7a707d:
cmp dword ptr [ebp + ecx*1 - 014h], -1
je short loc_7a709f
mov edx, dword ptr [edi]
mov edx, dword ptr [edx + 010h]
mov ebx, dword ptr [ebp + ecx*1 - 024h]
mov dword ptr [eax + edx*1], ebx
mov edx, dword ptr [edi]
mov ebx, dword ptr [edx + 8]
mov edx, dword ptr [ebp + ecx*1 - 014h]
mov dword ptr [eax + ebx*1], edx
add eax, 4
loc_7a709f:
add ecx, 4
cmp ecx, 010h
jb short loc_7a707d
xor eax, eax
cmp dword ptr [ebp + 0Ch], eax
jbe short loc_7a70cb
loc_7a70ae:
mov ecx, dword ptr [ebp + 010h]
mov edi, dword ptr [esi + 014h]
lea ecx, [ecx + eax*4]
mov edx, dword ptr [ecx]
mov edx, dword ptr [edi + edx*4]
mov edx, dword ptr [edx + 0Ch]
mov edx, dword ptr [ebp + edx*4 - 024h]
inc eax
cmp eax, dword ptr [ebp + 0Ch]
mov dword ptr [ecx], edx
jb short loc_7a70ae
loc_7a70cb:
xor eax, eax
loc_7a70cd:
pop edi
pop esi
pop ebx
leave
ret 0Ch
.text ends
end
