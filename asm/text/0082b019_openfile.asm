.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern __sopen:near
extern unk_c9ac4c:byte
extern unk_c9af98:byte
public __openfile
public loc_82b04b
public loc_82b052
public loc_82b057
public loc_82b05a
public loc_82b062
public loc_82b0a2
public loc_82b0b6
public loc_82b0c0
public loc_82b0d6
public loc_82b0e3
public loc_82b102
public loc_82b116
public loc_82b11b
public loc_82b11f
public loc_82b12e
public loc_82b139
public loc_82b144
public loc_82b15e
public loc_82b162
public loc_82b17c
.text segment byte public use32 'CODE'
__openfile:
push ebp
mov ebp, esp
push ecx
push ecx
push ebx
push esi
mov esi, dword ptr ds:[unk_c9af98]
push edi
mov edi, dword ptr [ebp + 0Ch]
mov al, byte ptr [edi]
xor ebx, ebx
cmp al, 061h
mov dword ptr [ebp - 8], ebx
mov dword ptr [ebp - 4], ebx
je short loc_82b052
cmp al, 072h
je short loc_82b04b
cmp al, 077h
jne near ptr loc_82b15e
mov ecx, 0301h
jmp short loc_82b057
loc_82b04b:
xor ecx, ecx
or esi, 1
jmp short loc_82b05a
loc_82b052:
mov ecx, 0109h
loc_82b057:
or esi, 2
loc_82b05a:
xor edx, edx
inc edx
jmp near ptr loc_82b139
loc_82b062:
cmp edx, ebx
je near ptr loc_82b144
movsx eax, al
cmp eax, 054h
jg short loc_82b0e3
je short loc_82b0d6
sub eax, 02Bh
je short loc_82b0c0
sub eax, 019h
je short loc_82b0b6
sub eax, 0Eh
je short loc_82b0a2
dec eax
jne near ptr loc_82b11b
cmp dword ptr [ebp - 4], ebx
jne near ptr loc_82b11b
mov dword ptr [ebp - 4], 1
or ecx, 020h
jmp near ptr loc_82b139
loc_82b0a2:
cmp dword ptr [ebp - 4], ebx
jne short loc_82b11b
mov dword ptr [ebp - 4], 1
or ecx, 010h
jmp near ptr loc_82b139
loc_82b0b6:
test cl, 040h
jne short loc_82b11b
or ecx, 040h
jmp short loc_82b139
loc_82b0c0:
test cl, 2
jne short loc_82b11b
and ecx, 0FFFFFFFEh
and esi, 0FFFFFFFCh
or ecx, 2
or esi, 080h
jmp short loc_82b139
loc_82b0d6:
mov eax, 01000h
db 085h,0C8h ; test eax, ecx
jne short loc_82b11b
or ecx, eax
jmp short loc_82b139
loc_82b0e3:
sub eax, 062h
je short loc_82b12e
dec eax
je short loc_82b116
sub eax, 0Bh
je short loc_82b102
sub eax, 6
jne short loc_82b11b
test ch, 0C0h
jne short loc_82b11b
or ecx, 04000h
jmp short loc_82b139
loc_82b102:
cmp dword ptr [ebp - 8], ebx
jne short loc_82b11b
mov dword ptr [ebp - 8], 1
and esi, 0FFFFBFFFh
jmp short loc_82b139
loc_82b116:
cmp dword ptr [ebp - 8], ebx
je short loc_82b11f
loc_82b11b:
xor edx, edx
jmp short loc_82b139
loc_82b11f:
mov dword ptr [ebp - 8], 1
or esi, 04000h
jmp short loc_82b139
loc_82b12e:
test ch, 0C0h
jne short loc_82b11b
or ecx, 08000h
loc_82b139:
inc edi
mov al, byte ptr [edi]
db 03Ah,0C3h ; cmp al, bl
jne near ptr loc_82b062
loc_82b144:
push 01A4h
push dword ptr [ebp + 010h]
push ecx
push dword ptr [ebp + 8]
call near ptr __sopen
mov ecx, eax
add esp, 010h
cmp ecx, ebx
jge short loc_82b162
loc_82b15e:
xor eax, eax
jmp short loc_82b17c
loc_82b162:
mov eax, dword ptr [ebp + 014h]
inc dword ptr ds:[unk_c9ac4c]
mov dword ptr [eax + 0Ch], esi
mov dword ptr [eax + 4], ebx
mov dword ptr [eax], ebx
mov dword ptr [eax + 8], ebx
mov dword ptr [eax + 01Ch], ebx
mov dword ptr [eax + 010h], ecx
loc_82b17c:
pop edi
pop esi
pop ebx
leave
ret
.text ends
end
