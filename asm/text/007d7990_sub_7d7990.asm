.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public sub_7d7990
public loc_7d79d4
public loc_7d79e0
public loc_7d79f6
public loc_7d79fc
public loc_7d7a09
public loc_7d7a1c
public loc_7d7a42
public loc_7d7a5f
public loc_7d7a65
public loc_7d7a7c
public loc_7d7a84
public loc_7d7aa4
public loc_7d7ad5
public loc_7d7aed
public loc_7d7b07
public loc_7d7b17
public loc_7d7b30
public loc_7d7b47
public loc_7d7b6d
public loc_7d7b9e
public loc_7d7ba6
public loc_7d7bb1
public loc_7d7be3
public loc_7d7bf5
.text segment byte public use32 'CODE'
sub_7d7990:
mov edx, dword ptr [esp + 0Ch]
push ebx
push ebp
mov ebp, dword ptr [esp + 0Ch]
mov ebx, edx
push esi
mov al, byte ptr [ebp + 8]
mov esi, dword ptr [ebp]
shr ebx, 8
test al, al
push edi
mov byte ptr [esp + 014h], bl
jne near ptr loc_7d7aa4
mov al, byte ptr [ebp + 9]
cmp al, 8
jne short loc_7d7a1c
mov al, byte ptr [esp + 020h]
test al, al
mov eax, dword ptr [esp + 018h]
lea edi, [esi + eax*1]
lea eax, [edi + esi*1]
jns short loc_7d79f6
cmp esi, 1
jbe short loc_7d79e0
lea ecx, [esi - 1]
loc_7d79d4:
dec eax
dec edi
mov byte ptr [eax], dl
mov bl, byte ptr [edi]
dec eax
dec ecx
mov byte ptr [eax], bl
jne short loc_7d79d4
loc_7d79e0:
lea ecx, [esi + esi*1]
mov byte ptr [eax - 1], dl
pop edi
mov byte ptr [ebp + 0Ah], 2
mov byte ptr [ebp + 0Bh], 010h
mov dword ptr [ebp + 4], ecx
pop esi
pop ebp
pop ebx
ret
loc_7d79f6:
test esi, esi
jbe short loc_7d7a09
mov ecx, esi
loc_7d79fc:
mov bl, byte ptr [edi - 1]
dec edi
dec eax
mov byte ptr [eax], bl
dec eax
dec ecx
mov byte ptr [eax], dl
jne short loc_7d79fc
loc_7d7a09:
lea ecx, [esi + esi*1]
pop edi
mov byte ptr [ebp + 0Ah], 2
mov byte ptr [ebp + 0Bh], 010h
mov dword ptr [ebp + 4], ecx
pop esi
pop ebp
pop ebx
ret
loc_7d7a1c:
cmp al, 010h
jne near ptr loc_7d7bf5
mov al, byte ptr [esp + 020h]
test al, al
mov eax, dword ptr [esp + 018h]
lea edi, [esi + eax*1]
lea eax, [edi + esi*1]
jns short loc_7d7a7c
cmp esi, 1
jbe short loc_7d7a5f
lea ecx, [esi - 1]
mov dword ptr [esp + 018h], ecx
loc_7d7a42:
dec eax
mov byte ptr [eax], bl
dec eax
dec edi
mov byte ptr [eax], dl
dec eax
mov cl, byte ptr [edi]
dec edi
mov byte ptr [eax], cl
dec eax
mov cl, byte ptr [edi]
mov byte ptr [eax], cl
mov ecx, dword ptr [esp + 018h]
dec ecx
mov dword ptr [esp + 018h], ecx
jne short loc_7d7a42
loc_7d7a5f:
dec eax
mov byte ptr [eax], bl
mov byte ptr [eax - 1], dl
loc_7d7a65:
lea edx, [esi*4]
pop edi
mov byte ptr [ebp + 0Ah], 2
mov byte ptr [ebp + 0Bh], 020h
mov dword ptr [ebp + 4], edx
pop esi
pop ebp
pop ebx
ret
loc_7d7a7c:
test esi, esi
jbe short loc_7d7a65
mov dword ptr [esp + 018h], esi
loc_7d7a84:
mov cl, byte ptr [edi - 1]
dec edi
dec eax
dec edi
mov byte ptr [eax], cl
mov cl, byte ptr [edi]
dec eax
mov byte ptr [eax], cl
mov ecx, dword ptr [esp + 018h]
dec eax
mov byte ptr [eax], bl
dec eax
dec ecx
mov byte ptr [eax], dl
mov dword ptr [esp + 018h], ecx
jne short loc_7d7a84
jmp short loc_7d7a65
loc_7d7aa4:
cmp al, 2
jne near ptr loc_7d7bf5
mov al, byte ptr [ebp + 9]
cmp al, 8
jne near ptr loc_7d7b47
mov al, byte ptr [esp + 020h]
test al, al
mov eax, dword ptr [esp + 018h]
jns short loc_7d7b07
lea ecx, [eax + esi*2]
mov edi, esi
add edi, ecx
cmp esi, 1
lea eax, [edi + esi*1]
jbe short loc_7d7aed
lea ecx, [esi - 1]
loc_7d7ad5:
dec eax
dec edi
mov byte ptr [eax], dl
mov bl, byte ptr [edi]
dec eax
dec edi
mov byte ptr [eax], bl
mov bl, byte ptr [edi]
dec eax
dec edi
mov byte ptr [eax], bl
mov bl, byte ptr [edi]
dec eax
dec ecx
mov byte ptr [eax], bl
jne short loc_7d7ad5
loc_7d7aed:
mov byte ptr [eax - 1], dl
lea edx, [esi*4]
pop edi
mov byte ptr [ebp + 0Ah], 4
mov byte ptr [ebp + 0Bh], 020h
mov dword ptr [ebp + 4], edx
pop esi
pop ebp
pop ebx
ret
loc_7d7b07:
lea eax, [eax + esi*2]
mov ecx, esi
add ecx, eax
test esi, esi
lea eax, [ecx + esi*1]
jbe short loc_7d7b30
mov edi, esi
loc_7d7b17:
mov bl, byte ptr [ecx - 1]
dec ecx
dec eax
dec ecx
mov byte ptr [eax], bl
mov bl, byte ptr [ecx]
dec eax
dec ecx
mov byte ptr [eax], bl
mov bl, byte ptr [ecx]
dec eax
mov byte ptr [eax], bl
dec eax
dec edi
mov byte ptr [eax], dl
jne short loc_7d7b17
loc_7d7b30:
lea ecx, [esi*4]
pop edi
mov byte ptr [ebp + 0Bh], 020h
mov byte ptr [ebp + 0Ah], 4
mov dword ptr [ebp + 4], ecx
pop esi
pop ebp
pop ebx
ret
loc_7d7b47:
cmp al, 010h
jne near ptr loc_7d7bf5
mov al, byte ptr [esp + 020h]
mov ecx, esi
test al, al
mov eax, dword ptr [esp + 018h]
lea eax, [eax + esi*2]
jns short loc_7d7ba6
add ecx, eax
cmp esi, 1
lea eax, [ecx + esi*1]
jbe short loc_7d7b9e
lea edi, [esi - 1]
loc_7d7b6d:
dec eax
mov byte ptr [eax], bl
dec eax
dec ecx
mov byte ptr [eax], dl
dec eax
mov bl, byte ptr [ecx]
dec ecx
mov byte ptr [eax], bl
dec eax
mov bl, byte ptr [ecx]
dec ecx
mov byte ptr [eax], bl
dec eax
mov bl, byte ptr [ecx]
dec ecx
mov byte ptr [eax], bl
dec eax
mov bl, byte ptr [ecx]
dec ecx
mov byte ptr [eax], bl
dec eax
mov bl, byte ptr [ecx]
dec ecx
mov byte ptr [eax], bl
dec eax
mov bl, byte ptr [ecx]
dec edi
mov byte ptr [eax], bl
mov bl, byte ptr [esp + 014h]
jne short loc_7d7b6d
loc_7d7b9e:
dec eax
mov byte ptr [eax], bl
mov byte ptr [eax - 1], dl
jmp short loc_7d7be3
loc_7d7ba6:
add ecx, eax
test esi, esi
lea eax, [ecx + esi*1]
jbe short loc_7d7be3
mov edi, esi
loc_7d7bb1:
mov bl, byte ptr [ecx - 1]
dec ecx
dec eax
dec ecx
mov byte ptr [eax], bl
mov bl, byte ptr [ecx]
dec eax
dec ecx
mov byte ptr [eax], bl
mov bl, byte ptr [ecx]
dec eax
dec ecx
mov byte ptr [eax], bl
mov bl, byte ptr [ecx]
dec eax
dec ecx
mov byte ptr [eax], bl
mov bl, byte ptr [ecx]
dec eax
dec ecx
mov byte ptr [eax], bl
mov bl, byte ptr [ecx]
dec eax
mov byte ptr [eax], bl
mov bl, byte ptr [esp + 014h]
dec eax
mov byte ptr [eax], bl
dec eax
dec edi
mov byte ptr [eax], dl
jne short loc_7d7bb1
loc_7d7be3:
lea ecx, [esi*8]
mov byte ptr [ebp + 0Bh], 040h
mov byte ptr [ebp + 0Ah], 4
mov dword ptr [ebp + 4], ecx
loc_7d7bf5:
pop edi
pop esi
pop ebp
pop ebx
ret
db 090h,090h,090h,090h,090h,090h
.text ends
end
