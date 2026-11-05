.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern sub_667720:near
public sub_668fe0
public loc_668ff8
public loc_669009
public loc_66900d
public loc_669024
public loc_669040
public loc_669057
public loc_669065
public loc_66906a
public loc_66907c
.text segment byte public use32 'CODE'
sub_668fe0:
push esi
mov esi, ecx
mov ecx, dword ptr [esi + 020h]
mov edx, dword ptr [ecx]
test edx, edx
mov eax, 0C8h
jne short loc_668ff8
mov eax, 0516h
pop esi
ret
loc_668ff8:
push ebx
mov ebx, dword ptr [esi + 024h]
push edi
lea edi, [ebx + 1]
cmp edi, edx
jge short loc_66900d
mov eax, 0384h
loc_669009:
pop edi
pop ebx
pop esi
ret
loc_66900d:
jne short loc_669024
mov al, byte ptr [esi + 028h]
and al, 4
neg al
pop edi
pop ebx
pop esi
sbb eax, eax
and eax, 3
add eax, 0384h
ret
loc_669024:
cmp ebx, edx
jne short loc_669009
mov edx, dword ptr [esi + 010h]
inc edx
mov dword ptr [esi + 010h], edx
mov edi, edx
mov edx, dword ptr [esi + 0Ch]
cmp edx, 3
ja short loc_669009
db 0FFh,024h,095h,07Ch,090h,066h,00h ; jmp dword ptr [edx*4 + 0x66907c]
loc_669040:
mov ecx, dword ptr [esi + 028h]
test cl, 8
mov eax, 0516h
db 074h,0BCh ; je 0x669009
pop edi
and ecx, 0FFFFFF8Fh
pop ebx
mov dword ptr [esi + 028h], ecx
pop esi
ret
loc_669057:
cmp edi, 1
je short loc_669065
pop edi
pop ebx
mov eax, 0516h
pop esi
ret
loc_669065:
call near ptr sub_667720
loc_66906a:
pop edi
pop ebx
mov dword ptr [esi + 024h], 0
mov ecx, esi
pop esi
db 0E9h,065h,0FFh,0FFh,0FFh ; jmp 0x668fe0
db 090h
loc_66907c:
dd offset loc_669040
db 057h,090h,066h,00h,065h,090h,066h,00h,06Ah,090h,066h,00h,090h,090h,090h,090h
.text ends
end
