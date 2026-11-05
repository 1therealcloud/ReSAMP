.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public ?LexOperator@CTokenize@D3DXShader@@IAEIPBDPAD@Z
public loc_76e97d
public loc_76e985
public loc_76e9bd
public loc_76e9cd
public loc_76e9d2
public loc_76e9e9
public loc_76e9ed
public loc_76ea1a
public loc_76ea1d
public loc_76ea24
public loc_76ea37
public loc_76ea3d
public loc_76ea4a
public loc_76ea4c
.text segment byte public use32 'CODE'
?LexOperator@CTokenize@D3DXShader@@IAEIPBDPAD@Z:
push ebp
mov ebp, esp
push ecx
mov eax, dword ptr [ebp + 0Ch]
and dword ptr [eax], 0
push ebx
push esi
mov esi, dword ptr [ebp + 8]
mov dl, byte ptr [esi]
mov byte ptr [eax], dl
mov dword ptr [ebp - 4], ecx
mov ecx, dword ptr [ecx + 4]
lea edx, [esi + 1]
cmp edx, ecx
push edi
mov dword ptr [ebp + 0Ch], ecx
jae near ptr loc_76ea1a
mov bl, byte ptr [esi]
cmp bl, 023h
jne short loc_76e985
mov cl, byte ptr [edx]
db 03Ah,0CBh ; cmp cl, bl
je short loc_76e97d
cmp cl, 040h
jne short loc_76e985
loc_76e97d:
mov byte ptr [eax + 1], cl
jmp near ptr loc_76ea4a
loc_76e985:
mov dl, byte ptr [edx]
db 03Ah,0DAh ; cmp bl, dl
jne short loc_76e9ed
movsx edi, bl
cmp edi, 03Ah
jg short loc_76e9bd
je short loc_76e9cd
sub edi, 026h
je short loc_76e9cd
sub edi, 5
je short loc_76e9cd
dec edi
dec edi
je short loc_76e9cd
dec edi
jne short loc_76ea1a
lea ecx, [esi + 2]
cmp ecx, dword ptr [ebp + 0Ch]
jae short loc_76ea1a
cmp byte ptr [ecx], 02Eh
jne short loc_76ea1a
mov byte ptr [eax + 1], dl
mov cl, byte ptr [ecx]
mov byte ptr [eax + 2], cl
jmp short loc_76e9e9
loc_76e9bd:
sub edi, 03Ch
je short loc_76e9d2
dec edi
je short loc_76e9cd
dec edi
je short loc_76e9d2
sub edi, 03Eh
jne short loc_76ea1a
loc_76e9cd:
mov byte ptr [eax + 1], dl
jmp short loc_76ea4a
loc_76e9d2:
mov ecx, dword ptr [ebp - 4]
mov byte ptr [eax + 1], dl
lea edx, [esi + 2]
cmp edx, dword ptr [ecx + 4]
jae short loc_76ea4a
cmp byte ptr [edx], 03Dh
jne short loc_76ea4a
mov byte ptr [eax + 2], 03Dh
loc_76e9e9:
push 3
jmp short loc_76ea4c
loc_76e9ed:
cmp dl, 03Dh
jne short loc_76ea3d
movsx ecx, bl
cmp ecx, 02Fh
jg short loc_76ea24
je short loc_76ea37
cmp ecx, 021h
je short loc_76ea37
cmp ecx, 024h
jle short loc_76ea1a
cmp ecx, 026h
jle short loc_76ea37
cmp ecx, 029h
jle short loc_76ea1a
cmp ecx, 02Bh
jle short loc_76ea37
cmp ecx, 02Dh
je short loc_76ea37
loc_76ea1a:
xor eax, eax
inc eax
loc_76ea1d:
pop edi
pop esi
pop ebx
leave
ret 8
loc_76ea24:
sub ecx, 03Ch
je short loc_76ea37
dec ecx
dec ecx
je short loc_76ea37
sub ecx, 020h
je short loc_76ea37
sub ecx, 01Eh
jne short loc_76ea1a
loc_76ea37:
mov byte ptr [eax + 1], 03Dh
jmp short loc_76ea4a
loc_76ea3d:
cmp bl, 02Dh
jne short loc_76ea1a
cmp dl, 03Eh
jne short loc_76ea1a
mov byte ptr [eax + 1], dl
loc_76ea4a:
push 2
loc_76ea4c:
pop eax
jmp short loc_76ea1d
.text ends
end
