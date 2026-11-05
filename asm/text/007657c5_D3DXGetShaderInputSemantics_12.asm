.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _D3DXGetShaderInputSemantics@12
public loc_7657de
public loc_7657ec
public loc_76581f
public loc_76583a
public loc_76587f
public loc_765882
public loc_76589f
public loc_7658a5
public loc_7658ad
public loc_7658c3
public loc_7658fa
public loc_765916
public loc_76591d
public loc_765924
public loc_765927
public loc_765947
public loc_76594d
public loc_765958
public loc_765962
public loc_76598a
public loc_7659b3
public loc_7659bd
public loc_7659df
public loc_7659f7
public loc_765a1a
public loc_765a38
public loc_765a4b
public loc_765a50
public loc_765a58
public loc_765a62
public loc_765a67
public loc_765a83
public loc_765a86
public loc_765aa3
public loc_765aa6
public loc_765abe
public loc_765ac1
public loc_765acd
public loc_765acf
public loc_765ad0
public loc_765ad6
public loc_765ae9
public loc_765b3a
public loc_765b3d
public loc_765b5e
public loc_765b68
public loc_765b6d
public loc_765b75
.text segment byte public use32 'CODE'
_D3DXGetShaderInputSemantics@12:
push ebp
mov ebp, esp
sub esp, 018h
mov ecx, dword ptr [ebp + 8]
test ecx, ecx
push ebx
push edi
jne short loc_7657de
mov eax, 08876086Ch
jmp near ptr loc_765ad0
loc_7657de:
mov eax, dword ptr [ebp + 010h]
and dword ptr [ebp + 8], 0
test eax, eax
je short loc_7657ec
and dword ptr [eax], 0
loc_7657ec:
push esi
mov esi, dword ptr [ecx]
mov eax, esi
mov edx, 0FFFF0000h
and eax, edx
cmp eax, 046580000h
mov dword ptr [ebp - 010h], esi
je near ptr loc_765acd
cmp eax, 0FFFE0000h
je near ptr loc_765ad6
cmp eax, edx
je short loc_76581f
mov eax, 088760B59h
jmp near ptr loc_765acf
loc_76581f:
mov al, byte ptr [ecx + 1]
cmp al, 3
jne near ptr loc_7658ad
mov esi, dword ptr [ebp + 0Ch]
lea eax, [ecx + 4]
mov ecx, 0FFFFh
mov ebx, 07FFFh
loc_76583a:
mov edx, dword ptr [eax]
and edx, ecx
cmp edx, 01Fh
jne short loc_765882
mov edx, dword ptr [eax + 8]
mov edi, edx
shr edi, 014h
and edi, 0700h
and edx, 01800h
or edi, edx
cmp edi, 0100h
jne short loc_765882
test esi, esi
je short loc_76587f
mov edi, dword ptr [eax + 4]
mov edx, dword ptr [ebp + 8]
and edi, ecx
shl edx, 3
mov dword ptr [edx + esi*1], edi
xor edi, edi
mov di, word ptr [eax + 6]
and edi, ebx
mov dword ptr [edx + esi*1 + 4], edi
loc_76587f:
inc dword ptr [ebp + 8]
loc_765882:
mov edx, dword ptr [eax]
mov edi, edx
and edi, ecx
cmp edi, ecx
je near ptr loc_765ac1
cmp edi, 0FFFEh
jne short loc_76589f
shr edx, 010h
and edx, ebx
jmp short loc_7658a5
loc_76589f:
shr edx, 018h
and edx, 0Fh
loc_7658a5:
lea eax, [eax + edx*4]
add eax, 4
jmp short loc_76583a
loc_7658ad:
cmp al, 2
jne near ptr loc_765962
mov edi, dword ptr [ebp + 0Ch]
push 0Ah
lea esi, [ecx + 4]
mov ecx, 0FFFFh
pop ebx
loc_7658c3:
mov eax, dword ptr [esi]
and eax, ecx
cmp eax, 01Fh
jne short loc_765927
mov eax, dword ptr [esi + 8]
mov edx, eax
and edx, 07FFh
and eax, 0F0001800h
test edi, edi
je short loc_76591d
cmp eax, 0B0000000h
jne short loc_7658fa
mov eax, dword ptr [ebp + 8]
shl eax, 3
mov dword ptr [eax + edi*1], 5
mov dword ptr [eax + edi*1 + 4], edx
jmp short loc_765924
loc_7658fa:
cmp eax, 090000000h
jne short loc_765916
cmp edx, 2
jae short loc_765958
mov eax, dword ptr [ebp + 8]
shl eax, 3
and dword ptr [eax + edi*1 + 4], 0
mov dword ptr [eax + edi*1], ebx
jmp short loc_765924
loc_765916:
cmp eax, 0A0000800h
jne short loc_765958
loc_76591d:
cmp eax, 0A0000800h
je short loc_765927
loc_765924:
inc dword ptr [ebp + 8]
loc_765927:
mov eax, dword ptr [esi]
mov edx, eax
and edx, ecx
cmp edx, ecx
je near ptr loc_765ac1
cmp edx, 0FFFEh
jne short loc_765947
shr eax, 010h
and eax, 07FFFh
jmp short loc_76594d
loc_765947:
shr eax, 018h
and eax, 0Fh
loc_76594d:
lea esi, [esi + eax*4]
add esi, 4
jmp near ptr loc_7658c3
loc_765958:
mov eax, 080004005h
jmp near ptr loc_765acf
loc_765962:
cmp al, 1
jne short loc_765958
xor eax, eax
lea edi, [ebp - 018h]
stosd
stosw
mov eax, esi
xor edx, edx
sub al, 4
neg al
lea esi, [ecx + 4]
mov dword ptr [ebp - 8], edx
mov dword ptr [ebp - 0Ch], edx
mov ecx, 0FFFFh
sbb eax, eax
inc eax
mov dword ptr [ebp - 4], eax
loc_76598a:
mov eax, dword ptr [esi]
test eax, eax
mov edi, eax
jns short loc_7659df
and edi, 0F0001800h
cmp edi, 090000000h
jne short loc_7659bd
mov edx, eax
and edx, 07FFh
jne short loc_7659b3
mov dword ptr [ebp - 8], 1
jmp short loc_7659bd
loc_7659b3:
xor ebx, ebx
inc ebx
cmp edx, ebx
jne short loc_7659bd
mov dword ptr [ebp - 0Ch], ebx
loc_7659bd:
cmp dword ptr [ebp - 4], 0
je near ptr loc_765a58
cmp edi, 0B0000000h
jne near ptr loc_765a58
and eax, 07FFh
mov byte ptr [ebp + eax*1 - 018h], 1
jmp short loc_765a58
loc_7659df:
and edi, ecx
cmp edi, ecx
je short loc_765a62
cmp edi, 0FFFEh
jne short loc_7659f7
shr eax, 010h
and eax, 07FFFh
jmp short loc_765a4b
loc_7659f7:
cmp dword ptr [ebp - 4], edx
jne short loc_765a38
cmp edi, 040h
jb short loc_765a38
cmp edi, 04Ah
jbe short loc_765a1a
cmp edi, 04Bh
jbe short loc_765a38
cmp edi, 04Dh
jbe short loc_765a1a
cmp edi, 051h
jbe short loc_765a38
cmp edi, 057h
ja short loc_765a38
loc_765a1a:
mov edx, dword ptr [esi + 4]
mov ebx, edx
and ebx, 0F0001800h
cmp ebx, 0B0000000h
jne short loc_765a38
and edx, 07FFh
mov byte ptr [ebp + edx*1 - 018h], 1
loc_765a38:
mov edx, dword ptr [ebp - 010h]
and edx, ecx
cmp edx, 0200h
jb short loc_765a50
shr eax, 018h
and eax, 0Fh
loc_765a4b:
lea esi, [esi + eax*4]
jmp short loc_765a58
loc_765a50:
cmp edi, 051h
jne short loc_765a58
add esi, 014h
loc_765a58:
add esi, 4
xor edx, edx
jmp near ptr loc_76598a
loc_765a62:
mov eax, dword ptr [ebp + 0Ch]
xor ecx, ecx
loc_765a67:
cmp byte ptr [ebp + ecx*1 - 018h], 0
je short loc_765a86
cmp eax, edx
je short loc_765a83
mov esi, dword ptr [ebp + 8]
shl esi, 3
mov dword ptr [esi + eax*1], 5
mov dword ptr [esi + eax*1 + 4], ecx
loc_765a83:
inc dword ptr [ebp + 8]
loc_765a86:
inc ecx
cmp ecx, 6
jb short loc_765a67
cmp dword ptr [ebp - 8], edx
push 0Ah
pop ebx
je short loc_765aa6
cmp eax, edx
je short loc_765aa3
mov ecx, dword ptr [ebp + 8]
lea ecx, [eax + ecx*8]
mov dword ptr [ecx], ebx
mov dword ptr [ecx + 4], edx
loc_765aa3:
inc dword ptr [ebp + 8]
loc_765aa6:
cmp dword ptr [ebp - 0Ch], edx
je short loc_765ac1
test eax, eax
je short loc_765abe
mov ecx, dword ptr [ebp + 8]
lea eax, [eax + ecx*8]
mov dword ptr [eax], ebx
mov dword ptr [eax + 4], 1
loc_765abe:
inc dword ptr [ebp + 8]
loc_765ac1:
mov eax, dword ptr [ebp + 010h]
test eax, eax
je short loc_765acd
mov ecx, dword ptr [ebp + 8]
mov dword ptr [eax], ecx
loc_765acd:
xor eax, eax
loc_765acf:
pop esi
loc_765ad0:
pop edi
pop ebx
leave
ret 0Ch
loc_765ad6:
cmp byte ptr [ecx + 1], 2
mov edi, dword ptr [ebp + 0Ch]
sbb ebx, ebx
lea eax, [ecx + 4]
neg ebx
mov ecx, 0FFFFh
loc_765ae9:
mov edx, dword ptr [eax]
test edx, edx
js near ptr loc_765b75
and edx, ecx
cmp edx, 01Fh
jne short loc_765b3d
mov edx, dword ptr [eax + 8]
mov esi, edx
shr esi, 014h
and esi, 0700h
and edx, 01800h
or esi, edx
cmp esi, 0100h
jne short loc_765b3d
test edi, edi
je short loc_765b3a
mov esi, dword ptr [eax + 4]
mov edx, dword ptr [ebp + 8]
and esi, ecx
shl edx, 3
mov dword ptr [edx + edi*1], esi
xor esi, esi
mov si, word ptr [eax + 6]
and esi, 07FFFh
mov dword ptr [edx + edi*1 + 4], esi
loc_765b3a:
inc dword ptr [ebp + 8]
loc_765b3d:
mov edx, dword ptr [eax]
mov esi, edx
and esi, ecx
cmp esi, ecx
je near ptr loc_765ac1
cmp esi, 0FFFEh
jne short loc_765b5e
shr edx, 010h
and edx, 07FFFh
jmp short loc_765b68
loc_765b5e:
test ebx, ebx
jne short loc_765b6d
shr edx, 018h
and edx, 0Fh
loc_765b68:
lea eax, [eax + edx*4]
jmp short loc_765b75
loc_765b6d:
cmp esi, 051h
jne short loc_765b75
add eax, 014h
loc_765b75:
add eax, 4
jmp near ptr loc_765ae9
.text ends
end
