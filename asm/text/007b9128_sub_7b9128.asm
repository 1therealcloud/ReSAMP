.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern sub_7b9037:near
extern unk_858c54:byte
public sub_7b9128
public loc_7b914f
public loc_7b9187
public loc_7b9193
public loc_7b91c3
public loc_7b91e1
public loc_7b91f0
.text segment byte public use32 'CODE'
sub_7b9128:
push ebp
mov ebp, esp
sub esp, 0Ch
cmp dword ptr [ebp + 010h], 8
push ebx
push esi
push edi
mov edi, dword ptr [ebp + 8]
mov dword ptr [ebp - 8], edi
jb short loc_7b9187
mov esi, dword ptr [ebp + 010h]
and esi, 0FFFFFFF8h
mov dword ptr [ebp - 4], esi
mov edx, dword ptr [ebp - 4]
mov eax, dword ptr [ebp + 0Ch]
mov ecx, dword ptr [ebp + 8]
loc_7b914f:
movlps xmm0, qword ptr [eax]
movhps xmm0, qword ptr [eax + 8]
add eax, 010h
call near ptr sub_7b9037
movlps qword ptr [ecx], xmm0
movhps qword ptr [ecx + 8], xmm0
movlps qword ptr [ecx + 010h], xmm3
movhps qword ptr [ecx + 018h], xmm3
add ecx, 020h
sub edx, 8
jne short loc_7b914f
mov eax, dword ptr [ebp + 0Ch]
sub dword ptr [ebp + 010h], esi
lea eax, [eax + esi*2]
mov dword ptr [ebp + 0Ch], eax
lea eax, [edi + esi*4]
mov dword ptr [ebp + 8], eax
loc_7b9187:
xor ebx, ebx
cmp dword ptr [ebp + 010h], ebx
jbe short loc_7b91f0
mov edi, 0400h
loc_7b9193:
mov eax, dword ptr [ebp + 0Ch]
movzx ecx, word ptr [eax + ebx*2]
mov edx, ecx
mov esi, ecx
and edx, 07C00h
and esi, 0FFFF8000h
shl esi, 010h
mov eax, edx
neg eax
sbb eax, eax
and eax, edi
and ecx, 03FFh
or eax, ecx
cmp edx, edi
ja short loc_7b91c3
mov edx, edi
loc_7b91c3:
add edx, 019800h
shl edx, 0Dh
or edx, esi
test eax, eax
mov dword ptr [ebp - 0Ch], eax
fild dword ptr [ebp - 0Ch]
mov dword ptr [ebp - 4], edx
jge short loc_7b91e1
fadd dword ptr ds:[unk_858c54]
loc_7b91e1:
mov eax, dword ptr [ebp + 8]
fmul dword ptr [ebp - 4]
fstp dword ptr [eax + ebx*4]
inc ebx
cmp ebx, dword ptr [ebp + 010h]
jb short loc_7b9193
loc_7b91f0:
mov eax, dword ptr [ebp - 8]
pop edi
pop esi
pop ebx
leave
ret 0Ch
.text ends
end
