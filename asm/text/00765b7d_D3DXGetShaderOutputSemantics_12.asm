.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _D3DXGetShaderOutputSemantics@12
public loc_765b96
public loc_765ba0
public loc_765bd4
public loc_765bea
public loc_765bf1
public loc_765bf4
public loc_765bf9
public loc_765bfb
public loc_765bfc
public loc_765c01
public loc_765c1b
public loc_765c3d
public loc_765c4c
public loc_765c64
public loc_765c7d
public loc_765c88
public loc_765c8e
public loc_765c91
public loc_765c96
public loc_765c9b
public loc_765cb7
public loc_765cba
public loc_765cc2
public loc_765cde
public loc_765ce1
public loc_765cec
public loc_765d00
public loc_765d49
public loc_765d4c
public loc_765d6d
public loc_765d73
public loc_765d7b
public loc_765d96
public loc_765db8
public loc_765dc7
public loc_765dd6
public loc_765dee
public loc_765e07
public loc_765e11
public loc_765e17
public loc_765e1a
public loc_765e22
public loc_765e2a
public loc_765e40
public loc_765e41
public loc_765e49
public loc_765e5f
public loc_765e60
public loc_765e68
public loc_765e7c
public loc_765e8a
public loc_765e91
public loc_765e95
public loc_765e96
.text segment byte public use32 'CODE'
_D3DXGetShaderOutputSemantics@12:
push ebp
mov ebp, esp
sub esp, 02Ch
mov ecx, dword ptr [ebp + 8]
and dword ptr [ebp - 8], 0
test ecx, ecx
push edi
jne short loc_765b96
mov eax, 08876086Ch
jmp short loc_765bfc
loc_765b96:
mov eax, dword ptr [ebp + 010h]
test eax, eax
je short loc_765ba0
and dword ptr [eax], 0
loc_765ba0:
push ebx
mov bl, byte ptr [ecx + 1]
cmp bl, 2
sbb eax, eax
neg eax
mov dword ptr [ebp - 0Ch], eax
mov eax, dword ptr [ecx]
mov edx, 0FFFF0000h
and eax, edx
cmp eax, 046580000h
je short loc_765bf9
cmp eax, 0FFFE0000h
je near ptr loc_765cec
cmp eax, edx
je short loc_765bd4
mov eax, 088760B59h
jmp short loc_765bfb
loc_765bd4:
cmp bl, 2
jae short loc_765c01
mov eax, dword ptr [ebp + 0Ch]
test eax, eax
je short loc_765bea
and dword ptr [eax + 4], 0
mov dword ptr [eax], 0Ah
loc_765bea:
mov dword ptr [ebp - 8], 1
loc_765bf1:
mov edx, dword ptr [ebp - 8]
loc_765bf4:
mov eax, dword ptr [ebp + 010h]
mov dword ptr [eax], edx
loc_765bf9:
xor eax, eax
loc_765bfb:
pop ebx
loc_765bfc:
pop edi
leave
ret 0Ch
loc_765c01:
xor eax, eax
lea edi, [ebp - 01Ch]
stosd
stosd
stosd
stosd
xor eax, eax
lea edi, [ebp - 02Ch]
stosd
stosd
stosd
stosd
lea edi, [ecx + 4]
mov edx, 0FFFFh
loc_765c1b:
mov eax, dword ptr [edi]
test eax, eax
mov ecx, eax
jns short loc_765c4c
and ecx, 0F0001800h
and eax, 07FFh
cmp ecx, 080000800h
jne short loc_765c3d
mov byte ptr [ebp + eax*1 - 01Ch], 1
jmp short loc_765c91
loc_765c3d:
cmp ecx, 090000800h
jne short loc_765c91
mov byte ptr [ebp + eax*1 - 02Ch], 1
jmp short loc_765c91
loc_765c4c:
and ecx, edx
cmp ecx, edx
je short loc_765c96
cmp ecx, 0FFFEh
jne short loc_765c64
shr eax, 010h
and eax, 07FFFh
jmp short loc_765c8e
loc_765c64:
cmp ecx, 051h
je short loc_765c7d
cmp ecx, 030h
je short loc_765c7d
cmp ecx, 02Fh
je short loc_765c7d
cmp ecx, 01Fh
jne short loc_765c91
add edi, 4
jmp short loc_765c91
loc_765c7d:
cmp dword ptr [ebp - 0Ch], 0
je short loc_765c88
add edi, 014h
jmp short loc_765c91
loc_765c88:
shr eax, 018h
and eax, 0Fh
loc_765c8e:
lea edi, [edi + eax*4]
loc_765c91:
add edi, 4
jmp short loc_765c1b
loc_765c96:
mov eax, dword ptr [ebp + 0Ch]
xor ecx, ecx
loc_765c9b:
cmp byte ptr [ebp + ecx*1 - 01Ch], 0
je short loc_765cba
test eax, eax
je short loc_765cb7
mov edx, dword ptr [ebp - 8]
shl edx, 3
mov dword ptr [edx + eax*1], 0Ah
mov dword ptr [edx + eax*1 + 4], ecx
loc_765cb7:
inc dword ptr [ebp - 8]
loc_765cba:
inc ecx
cmp ecx, 010h
jb short loc_765c9b
xor ecx, ecx
loc_765cc2:
cmp byte ptr [ebp + ecx*1 - 02Ch], 0
je short loc_765ce1
test eax, eax
je short loc_765cde
mov edx, dword ptr [ebp - 8]
shl edx, 3
mov dword ptr [edx + eax*1], 0Ch
mov dword ptr [edx + eax*1 + 4], ecx
loc_765cde:
inc dword ptr [ebp - 8]
loc_765ce1:
inc ecx
cmp ecx, 010h
jb short loc_765cc2
jmp near ptr loc_765bf1
loc_765cec:
cmp bl, 3
mov edx, 0FFFFh
jne near ptr loc_765d7b
mov edi, dword ptr [ebp + 0Ch]
lea eax, [ecx + 4]
loc_765d00:
mov ecx, dword ptr [eax]
and ecx, edx
cmp ecx, 01Fh
jne short loc_765d4c
mov ecx, dword ptr [eax + 8]
mov ebx, ecx
shr ebx, 014h
and ebx, 0700h
and ecx, 01800h
or ebx, ecx
cmp ebx, 0600h
jne short loc_765d4c
test edi, edi
je short loc_765d49
mov ebx, dword ptr [eax + 4]
mov ecx, dword ptr [ebp - 8]
and ebx, edx
shl ecx, 3
mov dword ptr [ecx + edi*1], ebx
xor ebx, ebx
mov bx, word ptr [eax + 6]
and ebx, 07FFFh
mov dword ptr [ecx + edi*1 + 4], ebx
loc_765d49:
inc dword ptr [ebp - 8]
loc_765d4c:
mov ecx, dword ptr [eax]
mov ebx, ecx
and ebx, edx
cmp ebx, edx
je near ptr loc_765bf1
cmp ebx, 0FFFEh
jne short loc_765d6d
shr ecx, 010h
and ecx, 07FFFh
jmp short loc_765d73
loc_765d6d:
shr ecx, 018h
and ecx, 0Fh
loc_765d73:
lea eax, [eax + ecx*4]
add eax, 4
jmp short loc_765d00
loc_765d7b:
xor eax, eax
lea edi, [ebp - 4]
stosw
stosb
xor eax, eax
lea edi, [ebp - 014h]
stosd
stosd
xor eax, eax
lea edi, [ebp + 0Ah]
stosw
lea edi, [ecx + 4]
xor ebx, ebx
loc_765d96:
mov eax, dword ptr [edi]
test eax, eax
mov ecx, eax
jns short loc_765dd6
and ecx, 0F0001800h
and eax, 07FFh
cmp ecx, 0C0000000h
jne short loc_765db8
mov byte ptr [ebp + eax*1 - 4], 1
jmp short loc_765e1a
loc_765db8:
cmp ecx, 0D0000000h
jne short loc_765dc7
mov byte ptr [ebp + eax*1 + 0Ah], 1
jmp short loc_765e1a
loc_765dc7:
cmp ecx, 0E0000000h
jne short loc_765e1a
mov byte ptr [ebp + eax*1 - 014h], 1
jmp short loc_765e1a
loc_765dd6:
and ecx, edx
cmp ecx, edx
je short loc_765e22
cmp ecx, 0FFFEh
jne short loc_765dee
shr eax, 010h
and eax, 07FFFh
jmp short loc_765e17
loc_765dee:
cmp ecx, 051h
je short loc_765e07
cmp ecx, 030h
je short loc_765e07
cmp ecx, 02Fh
je short loc_765e07
cmp ecx, 01Fh
jne short loc_765e1a
add edi, 4
jmp short loc_765e1a
loc_765e07:
cmp dword ptr [ebp - 0Ch], ebx
je short loc_765e11
add edi, 014h
jmp short loc_765e1a
loc_765e11:
shr eax, 018h
and eax, 0Fh
loc_765e17:
lea edi, [edi + eax*4]
loc_765e1a:
add edi, 4
jmp near ptr loc_765d96
loc_765e22:
mov eax, dword ptr [ebp + 0Ch]
mov edx, dword ptr [ebp - 8]
xor ecx, ecx
loc_765e2a:
cmp byte ptr [ebp + ecx*1 - 014h], 0
je short loc_765e41
cmp eax, ebx
je short loc_765e40
mov dword ptr [eax + edx*8], 5
mov dword ptr [eax + edx*8 + 4], ecx
loc_765e40:
inc edx
loc_765e41:
inc ecx
cmp ecx, 8
jb short loc_765e2a
xor ecx, ecx
loc_765e49:
cmp byte ptr [ebp + ecx*1 + 0Ah], 0
je short loc_765e60
cmp eax, ebx
je short loc_765e5f
mov dword ptr [eax + edx*8], 0Ah
mov dword ptr [eax + edx*8 + 4], ecx
loc_765e5f:
inc edx
loc_765e60:
inc ecx
cmp ecx, 2
jb short loc_765e49
xor ecx, ecx
loc_765e68:
cmp byte ptr [ebp + ecx*1 - 4], 0
je short loc_765e96
cmp eax, ebx
je short loc_765e95
cmp ecx, ebx
jne short loc_765e7c
mov dword ptr [eax + edx*8], ebx
jmp short loc_765e91
loc_765e7c:
cmp ecx, 2
jne short loc_765e8a
mov dword ptr [eax + edx*8], 4
jmp short loc_765e91
loc_765e8a:
mov dword ptr [eax + edx*8], 0Bh
loc_765e91:
mov dword ptr [eax + edx*8 + 4], ebx
loc_765e95:
inc edx
loc_765e96:
inc ecx
cmp ecx, 3
jb short loc_765e68
jmp near ptr loc_765bf4
.text ends
end
