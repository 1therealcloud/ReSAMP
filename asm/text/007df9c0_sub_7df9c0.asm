.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern sub_7dfa90:near
extern unk_8832a8:byte
extern unk_8832aa:byte
extern unk_8832ac:byte
extern unk_8832ae:byte
extern unk_8832b0:byte
public sub_7df9c0
public loc_7df9ec
public loc_7df9fd
public loc_7dfa38
public loc_7dfa76
public loc_7dfa81
.text segment byte public use32 'CODE'
sub_7df9c0:
mov edx, dword ptr [esp + 4]
push ebx
xor eax, eax
push ebp
test edx, edx
push edi
je near ptr loc_7dfa81
mov edi, dword ptr [edx + 01Ch]
test edi, edi
je near ptr loc_7dfa81
mov ebx, dword ptr [esp + 014h]
cmp ebx, -1
jne short loc_7df9ec
mov ebx, 6
jmp short loc_7df9fd
loc_7df9ec:
test ebx, ebx
jl near ptr loc_7dfa81
cmp ebx, 9
jg near ptr loc_7dfa81
loc_7df9fd:
mov ebp, dword ptr [esp + 018h]
test ebp, ebp
jl short loc_7dfa81
cmp ebp, 2
jg short loc_7dfa81
mov ecx, dword ptr [edi + 07Ch]
push esi
lea esi, [ebx + ebx*2]
lea ecx, [ecx + ecx*2]
shl esi, 2
mov ecx, dword ptr [ecx*4 + unk_8832b0]
cmp ecx, dword ptr [esi + unk_8832b0]
je short loc_7dfa38
mov ecx, dword ptr [edx + 8]
test ecx, ecx
je short loc_7dfa38
push 1
push edx
call near ptr sub_7dfa90
add esp, 8
loc_7dfa38:
cmp dword ptr [edi + 07Ch], ebx
je short loc_7dfa76
xor edx, edx
mov dword ptr [edi + 07Ch], ebx
mov dx, word ptr [esi + unk_8832aa]
xor ecx, ecx
mov dword ptr [edi + 078h], edx
mov cx, word ptr [esi + unk_8832a8]
xor edx, edx
mov dword ptr [edi + 084h], ecx
mov dx, word ptr [esi + unk_8832ac]
xor ecx, ecx
mov dword ptr [edi + 088h], edx
mov cx, word ptr [esi + unk_8832ae]
mov dword ptr [edi + 074h], ecx
loc_7dfa76:
mov dword ptr [edi + 080h], ebp
pop esi
pop edi
pop ebp
pop ebx
ret
loc_7dfa81:
pop edi
pop ebp
mov eax, 0FFFFFFFEh
pop ebx
ret
db 090h,090h,090h,090h,090h,090h
.text ends
end
