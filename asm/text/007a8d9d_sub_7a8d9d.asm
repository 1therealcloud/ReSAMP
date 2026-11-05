.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern aFogMustBeAScal:byte
extern aPsizeMustBeASc:byte
extern aVertexShaderMu:byte
extern sub_7899a1:near
public sub_7a8d9d
public loc_7a8ddf
public loc_7a8e30
public loc_7a8e38
public loc_7a8e5a
public loc_7a8e6b
public loc_7a8e7c
public loc_7a8e80
public loc_7a8e87
public loc_7a8eab
public loc_7a8eb9
.text segment byte public use32 'CODE'
sub_7a8d9d:
push ebp
mov ebp, esp
sub esp, 024h
push esi
mov esi, ecx
xor edx, edx
xor eax, eax
cmp dword ptr [esi + 0ECh], edx
jne near ptr loc_7a8eb9
push ebx
push edi
lea edi, [ebp - 024h]
stosd
stosd
xor ebx, ebx
stosd
inc ebx
cmp dword ptr [esi + 8], edx
mov dword ptr [ebp - 0Ch], edx
mov dword ptr [ebp - 010h], edx
mov dword ptr [ebp - 8], edx
mov dword ptr [ebp - 014h], edx
stosd
mov dword ptr [ebp - 4], edx
jbe near ptr loc_7a8e7c
mov edi, 011BCh
loc_7a8ddf:
mov ecx, dword ptr [ebp - 4]
mov eax, dword ptr [esi + 014h]
mov eax, dword ptr [eax + ecx*4]
mov ecx, dword ptr [eax]
mov edx, dword ptr [esi + 010h]
mov ecx, dword ptr [edx + ecx*4]
test byte ptr [ecx + 4], 010h
je short loc_7a8e6b
mov ecx, dword ptr [eax + 050h]
movzx edx, word ptr [eax + 052h]
and ecx, 0FFFFh
dec ecx
je short loc_7a8e5a
sub ecx, 4
je short loc_7a8e38
sub ecx, 7
jne short loc_7a8e6b
test edx, edx
jne short loc_7a8e6b
cmp dword ptr [eax + 0Ch], edx
jbe short loc_7a8e6b
cmp dword ptr [ebp - 0Ch], edx
jne short loc_7a8e6b
push offset aFogMustBeAScal
push edi
push dword ptr [eax + 044h]
push esi
call near ptr sub_7899a1
mov dword ptr [ebp - 0Ch], ebx
loc_7a8e30:
add esp, 010h
mov dword ptr [ebp - 8], ebx
jmp short loc_7a8e6b
loc_7a8e38:
test edx, edx
jne short loc_7a8e6b
cmp dword ptr [eax + 0Ch], edx
jbe short loc_7a8e6b
cmp dword ptr [ebp - 010h], edx
jne short loc_7a8e6b
push offset aPsizeMustBeASc
push edi
push dword ptr [eax + 044h]
push esi
call near ptr sub_7899a1
mov dword ptr [ebp - 010h], ebx
jmp short loc_7a8e30
loc_7a8e5a:
test edx, edx
jne short loc_7a8e6b
mov ecx, dword ptr [eax + 0Ch]
mov eax, dword ptr [eax + 044h]
mov dword ptr [ebp + ecx*4 - 024h], ebx
mov dword ptr [ebp - 014h], eax
loc_7a8e6b:
inc dword ptr [ebp - 4]
mov eax, dword ptr [ebp - 4]
cmp eax, dword ptr [esi + 8]
jb near ptr loc_7a8ddf
xor edx, edx
loc_7a8e7c:
xor ecx, ecx
xor eax, eax
loc_7a8e80:
cmp dword ptr [ebp + eax*4 - 024h], edx
je short loc_7a8e87
inc ecx
loc_7a8e87:
inc eax
cmp eax, 4
jb short loc_7a8e80
cmp ecx, 4
je short loc_7a8eab
push offset aVertexShaderMu
push 011BDh
push dword ptr [ebp - 014h]
push esi
call near ptr sub_7899a1
add esp, 010h
mov dword ptr [ebp - 8], ebx
loc_7a8eab:
mov eax, dword ptr [ebp - 8]
neg eax
sbb eax, eax
pop edi
and eax, 080004005h
pop ebx
loc_7a8eb9:
pop esi
leave
ret
.text ends
end
