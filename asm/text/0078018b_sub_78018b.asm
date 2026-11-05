.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern sub_77f17e:near
extern sub_77f21d:near
extern sub_77f23d:near
extern sub_77f381:near
public sub_78018b
public loc_7801a7
public loc_7801ae
public loc_7801c6
public loc_78021c
public loc_78025a
public loc_78025c
public loc_78025f
public loc_780263
.text segment byte public use32 'CODE'
sub_78018b:
push ebp
mov ebp, esp
sub esp, 020h
cmp dword ptr [ebp + 0Ch], 0
jne short loc_7801c6
mov ecx, dword ptr [ebp + 8]
lea eax, [ebp + 8]
push eax
call near ptr sub_77f21d
test eax, eax
jge short loc_7801ae
loc_7801a7:
xor eax, eax
jmp near ptr loc_78025f
loc_7801ae:
mov eax, dword ptr [ebp + 010h]
mov ecx, dword ptr [ebp + 8]
cmp eax, dword ptr [ecx + 0Ch]
jae short loc_7801a7
cmp eax, 0FFFEh
jae short loc_7801a7
inc eax
jmp near ptr loc_78025f
loc_7801c6:
push ebx
push esi
mov esi, dword ptr [ebp + 8]
push edi
push 0
lea eax, [ebp + 0Ch]
push eax
lea eax, [ebp - 8]
push eax
push dword ptr [ebp + 0Ch]
mov ecx, esi
call near ptr sub_77f23d
test eax, eax
jl short loc_78025a
mov eax, dword ptr [ebp + 0Ch]
movzx ecx, word ptr [eax + 0Ah]
cmp dword ptr [ebp + 010h], ecx
jae short loc_78025a
mov eax, dword ptr [eax + 0Ch]
mov edx, dword ptr [esi + 8]
lea ecx, [eax + ecx*8]
cmp ecx, edx
ja short loc_78025a
mov ebx, dword ptr [esi + 0Ch]
mov esi, dword ptr [ebp - 8]
add eax, ebx
push 5
pop ecx
lea edi, [ebp - 020h]
rep movsd
mov dword ptr [ebp - 0Ch], eax
xor edi, edi
add eax, 4
cmp dword ptr [eax], edi
je short loc_78025a
mov dword ptr [ebp - 4], eax
loc_78021c:
mov eax, dword ptr [eax]
mov edx, dword ptr [ebp + 8]
lea ecx, [eax + 010h]
cmp ecx, dword ptr [edx + 8]
ja short loc_78025a
lea esi, [eax + ebx*1]
push esi
lea eax, [ebp - 020h]
push eax
mov ecx, edx
mov dword ptr [ebp + 0Ch], esi
call near ptr sub_77f17e
movzx ecx, word ptr [esi + 8]
imul eax, ecx
cmp edi, dword ptr [ebp + 010h]
je short loc_780263
add word ptr [ebp - 01Ah], ax
mov eax, dword ptr [ebp - 4]
add eax, 8
inc edi
cmp dword ptr [eax], 0
mov dword ptr [ebp - 4], eax
jne short loc_78021c
loc_78025a:
xor eax, eax
loc_78025c:
pop edi
pop esi
pop ebx
loc_78025f:
leave
ret 0Ch
loc_780263:
mov ecx, dword ptr [ebp - 0Ch]
mov ecx, dword ptr [ecx + edi*8]
test ecx, ecx
je short loc_78025a
mov edx, dword ptr [ebp + 8]
cmp ecx, dword ptr [edx + 8]
jae short loc_78025a
mov word ptr [ebp - 018h], ax
push esi
lea eax, [ebp - 020h]
mov dword ptr [ebp - 020h], ecx
push eax
mov ecx, edx
call near ptr sub_77f381
jmp short loc_78025c
.text ends
end
