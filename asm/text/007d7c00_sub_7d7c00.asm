.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public sub_7d7c00
public loc_7d7c41
public loc_7d7c59
public loc_7d7c6e
public loc_7d7c96
public loc_7d7cb0
public loc_7d7ccc
public loc_7d7cdd
public loc_7d7d11
public loc_7d7d3c
.text segment byte public use32 'CODE'
sub_7d7c00:
push esi
push edi
mov edi, dword ptr [esp + 0Ch]
mov cl, byte ptr [edi + 9]
mov esi, dword ptr [edi]
cmp cl, 8
jb near ptr loc_7d7d3c
mov al, byte ptr [edi + 8]
mov dl, 2
db 084h,0C2h ; test dl, al
jne near ptr loc_7d7d3c
push ebx
push ebp
test al, al
jne short loc_7d7c96
cmp cl, 8
jne short loc_7d7c59
mov eax, dword ptr [esp + 018h]
test esi, esi
lea ecx, [esi + eax*1 - 1]
lea eax, [ecx + esi*2]
jbe near ptr loc_7d7d11
mov ebp, esi
loc_7d7c41:
mov bl, byte ptr [ecx]
mov byte ptr [eax], bl
mov bl, byte ptr [ecx]
dec eax
mov byte ptr [eax], bl
mov bl, byte ptr [ecx]
dec eax
mov byte ptr [eax], bl
dec eax
dec ecx
dec ebp
jne short loc_7d7c41
jmp near ptr loc_7d7d11
loc_7d7c59:
mov ecx, dword ptr [esp + 018h]
test esi, esi
lea ecx, [ecx + esi*2 - 1]
lea eax, [ecx + esi*4]
jbe near ptr loc_7d7d11
mov ebp, esi
loc_7d7c6e:
mov bl, byte ptr [ecx]
mov byte ptr [eax], bl
mov bl, byte ptr [ecx - 1]
dec eax
mov byte ptr [eax], bl
mov bl, byte ptr [ecx]
dec eax
mov byte ptr [eax], bl
mov bl, byte ptr [ecx - 1]
dec eax
mov byte ptr [eax], bl
mov bl, byte ptr [ecx]
dec eax
mov byte ptr [eax], bl
mov bl, byte ptr [ecx - 1]
dec eax
dec ecx
mov byte ptr [eax], bl
dec eax
dec ecx
dec ebp
jne short loc_7d7c6e
jmp short loc_7d7d11
loc_7d7c96:
cmp al, 4
jne short loc_7d7d11
cmp cl, 8
jne short loc_7d7ccc
mov eax, dword ptr [esp + 018h]
test esi, esi
lea ecx, [eax + esi*2 - 1]
lea eax, [ecx + esi*2]
jbe short loc_7d7d11
mov ebp, esi
loc_7d7cb0:
mov bl, byte ptr [ecx]
mov byte ptr [eax], bl
mov bl, byte ptr [ecx - 1]
dec eax
dec ecx
mov byte ptr [eax], bl
mov bl, byte ptr [ecx]
dec eax
mov byte ptr [eax], bl
mov bl, byte ptr [ecx]
dec eax
mov byte ptr [eax], bl
dec eax
dec ecx
dec ebp
jne short loc_7d7cb0
jmp short loc_7d7d11
loc_7d7ccc:
mov ecx, dword ptr [esp + 018h]
test esi, esi
lea ecx, [ecx + esi*4 - 1]
lea eax, [ecx + esi*4]
jbe short loc_7d7d11
mov ebp, esi
loc_7d7cdd:
mov bl, byte ptr [ecx]
mov byte ptr [eax], bl
mov bl, byte ptr [ecx - 1]
dec eax
dec ecx
mov byte ptr [eax], bl
mov bl, byte ptr [ecx - 1]
dec eax
dec ecx
mov byte ptr [eax], bl
mov bl, byte ptr [ecx - 1]
dec eax
mov byte ptr [eax], bl
mov bl, byte ptr [ecx]
dec eax
mov byte ptr [eax], bl
mov bl, byte ptr [ecx - 1]
dec eax
mov byte ptr [eax], bl
mov bl, byte ptr [ecx]
dec eax
mov byte ptr [eax], bl
mov bl, byte ptr [ecx - 1]
dec eax
dec ecx
mov byte ptr [eax], bl
dec eax
dec ecx
dec ebp
jne short loc_7d7cdd
loc_7d7d11:
mov al, byte ptr [edi + 8]
mov cl, byte ptr [edi + 0Ah]
or al, dl
add cl, dl
mov byte ptr [edi + 8], al
mov al, byte ptr [edi + 9]
imul cl
mov byte ptr [edi + 0Bh], al
and eax, 0FFh
imul eax, esi
add eax, 7
pop ebp
shr eax, 3
mov byte ptr [edi + 0Ah], cl
mov dword ptr [edi + 4], eax
pop ebx
loc_7d7d3c:
pop edi
pop esi
ret
db 090h
.text ends
end
