.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _isdigit:near
extern sub_82aad4:near
extern sub_835e89:near
extern sub_83660b:near
extern unk_8e31bc:byte
extern unk_8e37d4:byte
public sub_8346e2
public loc_834723
public loc_834739
public loc_83473c
public loc_83474f
public loc_834759
public loc_834760
public loc_834768
public loc_83476f
public loc_83478d
public loc_834799
public loc_8347a2
public loc_8347b2
public loc_8347ba
public loc_8347c1
public loc_8347d4
public loc_8347f4
public loc_8347fb
public loc_834803
public loc_834811
public loc_834826
public loc_83482e
public loc_834837
public loc_834848
public loc_83484b
public loc_83484e
public loc_834869
public loc_83487a
public loc_834880
public loc_834887
public loc_834899
public loc_83489c
public loc_8348aa
public loc_8348c1
public loc_8348e1
public loc_8348f5
public loc_834912
public loc_834919
public loc_834922
public loc_834925
public loc_834934
public loc_834935
public loc_834938
public loc_834958
public loc_83495f
public loc_83496e
public loc_834978
public loc_83497a
public loc_834981
public loc_834986
public loc_83498b
public loc_8349a3
public loc_8349af
public loc_8349b1
public loc_8349b7
public loc_8349bb
public loc_8349c9
public loc_8349d3
public loc_8349e1
public loc_8349f6
public loc_834a06
public loc_834a0b
public loc_834a13
public loc_834a19
public loc_834a2d
public loc_834a33
public loc_834a58
public loc_834a63
public loc_834a6b
public loc_834a97
public loc_834aa0
public loc_834ab7
public loc_834abe
public loc_834ac6
public loc_834aec
.text segment byte public use32 'CODE'
sub_8346e2:
push ebp
mov ebp, esp
sub esp, 058h
mov eax, dword ptr ds:[unk_8e31bc]
xor eax, dword ptr [ebp + 4]
push ebx
push esi
mov dword ptr [ebp - 4], eax
xor eax, eax
push edi
mov edi, dword ptr [ebp + 010h]
lea esi, [ebp - 058h]
mov dword ptr [ebp - 8], esi
mov dword ptr [ebp - 02Ch], eax
mov dword ptr [ebp - 01Ch], 1
mov dword ptr [ebp - 0Ch], eax
mov dword ptr [ebp - 014h], eax
mov dword ptr [ebp - 028h], eax
mov dword ptr [ebp - 024h], eax
mov dword ptr [ebp - 020h], eax
mov dword ptr [ebp - 010h], eax
mov dword ptr [ebp - 018h], eax
mov dword ptr [ebp + 010h], edi
loc_834723:
mov cl, byte ptr [edi]
cmp cl, 020h
je short loc_834739
cmp cl, 9
je short loc_834739
cmp cl, 0Ah
je short loc_834739
cmp cl, 0Dh
jne short loc_83473c
loc_834739:
inc edi
jmp short loc_834723
loc_83473c:
mov bl, byte ptr [edi]
inc edi
cmp eax, 0Bh
db 0Fh,087h,073h,02h,00h,00h ; ja 0x8349bb
db 0FFh,024h,085h ; jmp dword ptr [eax*4 + 0x834aec]
dd offset loc_834aec
loc_83474f:
cmp bl, 031h
jl short loc_834760
cmp bl, 039h
jg short loc_834760
loc_834759:
push 3
jmp near ptr loc_83497a
loc_834760:
cmp bl, byte ptr ds:[unk_8e37d4]
jne short loc_83476f
loc_834768:
push 5
jmp near ptr loc_8349b1
loc_83476f:
movsx eax, bl
sub eax, 02Bh
je short loc_834799
dec eax
dec eax
je short loc_83478d
sub eax, 3
je near ptr loc_834826
mov dword ptr [ebp - 8], esi
dec edi
jmp near ptr loc_834938
loc_83478d:
push 2
pop eax
mov dword ptr [ebp - 02Ch], 08000h
db 0EBh,0A3h ; jmp 0x83473c
loc_834799:
and dword ptr [ebp - 02Ch], 0
push 2
pop eax
db 0EBh,09Ah ; jmp 0x83473c
loc_8347a2:
xor eax, eax
inc eax
cmp bl, 031h
mov dword ptr [ebp - 014h], eax
jl short loc_8347b2
cmp bl, 039h
jle short loc_834759
loc_8347b2:
cmp bl, byte ptr ds:[unk_8e37d4]
jne short loc_8347c1
loc_8347ba:
push 4
jmp near ptr loc_8349b1
loc_8347c1:
cmp bl, 02Bh
je short loc_8347fb
cmp bl, 02Dh
je short loc_8347fb
cmp bl, 030h
db 0Fh,084h,068h,0FFh,0FFh,0FFh ; je 0x83473c
loc_8347d4:
cmp bl, 043h
jle near ptr loc_834934
cmp bl, 045h
jle short loc_8347f4
cmp bl, 063h
jle near ptr loc_834934
cmp bl, 065h
jg near ptr loc_834934
loc_8347f4:
push 6
jmp near ptr loc_8349b1
loc_8347fb:
dec edi
push 0Bh
jmp near ptr loc_8349b1
loc_834803:
cmp bl, 031h
jl short loc_834811
cmp bl, 039h
jle near ptr loc_834759
loc_834811:
cmp bl, byte ptr ds:[unk_8e37d4]
je near ptr loc_834768
cmp bl, 030h
jne near ptr loc_834986
loc_834826:
xor eax, eax
inc eax
db 0E9h,0Eh,0FFh,0FFh,0FFh ; jmp 0x83473c
loc_83482e:
mov dword ptr [ebp - 014h], 1
jmp short loc_83484e
loc_834837:
cmp dword ptr [ebp - 0Ch], 019h
jae short loc_834848
inc dword ptr [ebp - 0Ch]
sub bl, 030h
mov byte ptr [esi], bl
inc esi
jmp short loc_83484b
loc_834848:
inc dword ptr [ebp - 010h]
loc_83484b:
mov bl, byte ptr [edi]
inc edi
loc_83484e:
movzx eax, bl
push eax
call near ptr _isdigit
test eax, eax
pop ecx
jne short loc_834837
cmp bl, byte ptr ds:[unk_8e37d4]
jne short loc_8348aa
jmp near ptr loc_8347ba
loc_834869:
xor eax, eax
inc eax
cmp dword ptr [ebp - 0Ch], 0
mov dword ptr [ebp - 014h], eax
mov dword ptr [ebp - 028h], eax
jne short loc_83489c
jmp short loc_834880
loc_83487a:
dec dword ptr [ebp - 010h]
mov bl, byte ptr [edi]
inc edi
loc_834880:
cmp bl, 030h
je short loc_83487a
jmp short loc_83489c
loc_834887:
cmp dword ptr [ebp - 0Ch], 019h
jae short loc_834899
inc dword ptr [ebp - 0Ch]
sub bl, 030h
mov byte ptr [esi], bl
inc esi
dec dword ptr [ebp - 010h]
loc_834899:
mov bl, byte ptr [edi]
inc edi
loc_83489c:
movzx eax, bl
push eax
call near ptr _isdigit
test eax, eax
pop ecx
jne short loc_834887
loc_8348aa:
cmp bl, 02Bh
je near ptr loc_8347fb
cmp bl, 02Dh
je near ptr loc_8347fb
jmp near ptr loc_8347d4
loc_8348c1:
movzx eax, bl
push eax
mov dword ptr [ebp - 028h], 1
call near ptr _isdigit
test eax, eax
pop ecx
je near ptr loc_834986
push 4
jmp near ptr loc_83497a
loc_8348e1:
cmp bl, 031h
lea ecx, [edi - 2]
mov dword ptr [ebp + 010h], ecx
jl short loc_8348f5
cmp bl, 039h
jle near ptr loc_834978
loc_8348f5:
movsx eax, bl
sub eax, 02Bh
je near ptr loc_8349af
dec eax
dec eax
je near ptr loc_8349a3
sub eax, 3
jne near ptr loc_8349c9
loc_834912:
push 8
jmp near ptr loc_8349b1
loc_834919:
mov dword ptr [ebp - 024h], 1
jmp short loc_834925
loc_834922:
mov bl, byte ptr [edi]
inc edi
loc_834925:
cmp bl, 030h
je short loc_834922
cmp bl, 031h
jl short loc_834934
cmp bl, 039h
jle short loc_834978
loc_834934:
dec edi
loc_834935:
mov dword ptr [ebp - 8], esi
loc_834938:
cmp dword ptr [ebp - 014h], 0
mov eax, dword ptr [ebp + 0Ch]
mov dword ptr [eax], edi
je near ptr loc_834a97
push 018h
pop eax
cmp dword ptr [ebp - 0Ch], eax
jbe short loc_83495f
cmp byte ptr [ebp - 041h], 5
jl short loc_834958
inc byte ptr [ebp - 041h]
loc_834958:
dec esi
inc dword ptr [ebp - 010h]
mov dword ptr [ebp - 0Ch], eax
loc_83495f:
cmp dword ptr [ebp - 0Ch], 0
jbe near ptr loc_834abe
jmp near ptr loc_834a33
loc_83496e:
cmp bl, 031h
jl short loc_834981
cmp bl, 039h
jg short loc_834981
loc_834978:
push 9
loc_83497a:
pop eax
dec edi
db 0E9h,0BBh,0FDh,0FFh,0FFh ; jmp 0x83473c
loc_834981:
cmp bl, 030h
je short loc_834912
loc_834986:
mov edi, dword ptr [ebp + 010h]
jmp short loc_834935
loc_83498b:
cmp dword ptr [ebp + 020h], 0
je short loc_8349b7
movsx eax, bl
sub eax, 02Bh
lea ecx, [edi - 1]
mov dword ptr [ebp + 010h], ecx
je short loc_8349af
dec eax
dec eax
jne short loc_8349c9
loc_8349a3:
or dword ptr [ebp - 01Ch], 0FFFFFFFFh
push 7
pop eax
db 0E9h,08Dh,0FDh,0FFh,0FFh ; jmp 0x83473c
loc_8349af:
push 7
loc_8349b1:
pop eax
db 0E9h,085h,0FDh,0FFh,0FFh ; jmp 0x83473c
loc_8349b7:
push 0Ah
pop eax
dec edi
loc_8349bb:
cmp eax, 0Ah
db 0Fh,085h,078h,0FDh,0FFh,0FFh ; jne 0x83473c
jmp near ptr loc_834935
loc_8349c9:
mov dword ptr [ebp - 8], esi
mov edi, ecx
jmp near ptr loc_834938
loc_8349d3:
mov dword ptr [ebp - 8], esi
mov dword ptr [ebp - 024h], 1
xor esi, esi
jmp short loc_8349f6
loc_8349e1:
movsx ecx, bl
lea eax, [esi + esi*4]
lea esi, [ecx + eax*2 - 030h]
cmp esi, 01450h
jg short loc_834a06
mov bl, byte ptr [edi]
inc edi
loc_8349f6:
movzx eax, bl
push eax
call near ptr _isdigit
test eax, eax
pop ecx
jne short loc_8349e1
jmp short loc_834a0b
loc_834a06:
mov esi, 01451h
loc_834a0b:
mov dword ptr [ebp - 020h], esi
movzx eax, bl
jmp short loc_834a19
loc_834a13:
mov al, byte ptr [edi]
inc edi
movzx eax, al
loc_834a19:
push eax
call near ptr _isdigit
test eax, eax
pop ecx
jne short loc_834a13
mov esi, dword ptr [ebp - 8]
dec edi
jmp near ptr loc_834938
loc_834a2d:
dec dword ptr [ebp - 0Ch]
inc dword ptr [ebp - 010h]
loc_834a33:
dec esi
cmp byte ptr [esi], 0
je short loc_834a2d
lea eax, [ebp - 03Ch]
push eax
push dword ptr [ebp - 0Ch]
lea eax, [ebp - 058h]
push eax
call near ptr sub_835e89
mov eax, dword ptr [ebp - 020h]
xor ecx, ecx
add esp, 0Ch
cmp dword ptr [ebp - 01Ch], ecx
jge short loc_834a58
neg eax
loc_834a58:
add eax, dword ptr [ebp - 010h]
cmp dword ptr [ebp - 024h], ecx
jne short loc_834a63
add eax, dword ptr [ebp + 018h]
loc_834a63:
cmp dword ptr [ebp - 028h], ecx
jne short loc_834a6b
sub eax, dword ptr [ebp + 01Ch]
loc_834a6b:
cmp eax, 01450h
jg short loc_834aa0
cmp eax, 0FFFFEBB0h
jl short loc_834ab7
push dword ptr [ebp + 014h]
push eax
lea eax, [ebp - 03Ch]
push eax
call near ptr sub_83660b
mov edx, dword ptr [ebp - 03Ch]
mov ebx, dword ptr [ebp - 03Ah]
mov esi, dword ptr [ebp - 036h]
mov eax, dword ptr [ebp - 032h]
add esp, 0Ch
jmp short loc_834ac6
loc_834a97:
mov dword ptr [ebp - 018h], 4
jmp short loc_834abe
loc_834aa0:
xor ebx, ebx
mov eax, 07FFFh
mov esi, 080000000h
xor edx, edx
mov dword ptr [ebp - 018h], 2
jmp short loc_834ac6
loc_834ab7:
mov dword ptr [ebp - 018h], 1
loc_834abe:
xor edx, edx
xor eax, eax
xor esi, esi
xor ebx, ebx
loc_834ac6:
mov ecx, dword ptr [ebp + 8]
or eax, dword ptr [ebp - 02Ch]
mov dword ptr [ecx + 2], ebx
mov dword ptr [ecx + 6], esi
mov word ptr [ecx + 0Ah], ax
mov eax, dword ptr [ebp - 018h]
mov word ptr [ecx], dx
mov ecx, dword ptr [ebp - 4]
xor ecx, dword ptr [ebp + 4]
pop edi
pop esi
pop ebx
call near ptr sub_82aad4
leave
ret
loc_834aec:
dd offset loc_83474f
dd offset loc_8347a2
dd offset loc_834803
dd offset loc_83482e
dd offset loc_834869
dd offset loc_8348c1
dd offset loc_8348e1
dd offset loc_83496e
dd offset loc_834919
dd offset loc_8349d3
dd offset loc_8349bb
dd offset loc_83498b
.text ends
end
