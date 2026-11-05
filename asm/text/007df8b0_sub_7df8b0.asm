.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern sub_7e77f0:near
extern unk_8832a8:byte
extern unk_8832aa:byte
extern unk_8832ac:byte
extern unk_8832ae:byte
public sub_7df8b0
public loc_7df900
public loc_7df9b3
.text segment byte public use32 'CODE'
sub_7df8b0:
mov eax, dword ptr [esp + 4]
push ebx
xor ebx, ebx
push esi
cmp eax, ebx
je near ptr loc_7df9b3
mov esi, dword ptr [eax + 01Ch]
cmp esi, ebx
je near ptr loc_7df9b3
cmp dword ptr [eax + 020h], ebx
je near ptr loc_7df9b3
cmp dword ptr [eax + 024h], ebx
je near ptr loc_7df9b3
mov dword ptr [eax + 014h], ebx
mov dword ptr [eax + 8], ebx
mov dword ptr [eax + 018h], ebx
mov dword ptr [eax + 02Ch], 2
mov ecx, dword ptr [esi + 8]
mov dword ptr [esi + 014h], ebx
mov dword ptr [esi + 010h], ecx
mov ecx, dword ptr [esi + 018h]
cmp ecx, ebx
jge short loc_7df900
mov dword ptr [esi + 018h], ebx
loc_7df900:
mov edx, dword ptr [esi + 018h]
push edi
neg edx
sbb edx, edx
push esi
and edx, 047h
add edx, 02Ah
mov dword ptr [esi + 4], edx
mov dword ptr [eax + 030h], 1
mov dword ptr [esi + 020h], ebx
call near ptr sub_7e77f0
mov eax, dword ptr [esi + 024h]
mov ecx, dword ptr [esi + 044h]
mov edx, dword ptr [esi + 03Ch]
add eax, eax
mov dword ptr [esi + 034h], eax
add esp, 4
mov word ptr [edx + ecx*2 - 2], bx
mov eax, dword ptr [esi + 044h]
mov edi, dword ptr [esi + 03Ch]
lea ecx, [eax + eax*1 - 2]
xor eax, eax
mov edx, ecx
shr ecx, 2
rep stosd
mov ecx, edx
xor edx, edx
and ecx, 3
rep stosb
mov eax, dword ptr [esi + 07Ch]
xor ecx, ecx
pop edi
lea eax, [eax + eax*2]
shl eax, 2
mov cx, word ptr [eax + unk_8832aa]
mov dword ptr [esi + 078h], ecx
mov dx, word ptr [eax + unk_8832a8]
xor ecx, ecx
mov dword ptr [esi + 084h], edx
mov cx, word ptr [eax + unk_8832ac]
xor edx, edx
mov dword ptr [esi + 088h], ecx
mov dx, word ptr [eax + unk_8832ae]
mov dword ptr [esi + 074h], edx
mov dword ptr [esi + 064h], ebx
mov dword ptr [esi + 054h], ebx
mov dword ptr [esi + 06Ch], ebx
mov dword ptr [esi + 070h], 2
mov dword ptr [esi + 058h], 2
mov dword ptr [esi + 060h], ebx
mov dword ptr [esi + 040h], ebx
pop esi
xor eax, eax
pop ebx
ret
loc_7df9b3:
pop esi
mov eax, 0FFFFFFFEh
pop ebx
ret
db 090h,090h,090h,090h,090h
.text ends
end
