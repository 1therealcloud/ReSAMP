.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern aIgnoringBadAda:byte
extern sub_7d3510:near
public sub_7e6fc0
public loc_7e6fd8
public loc_7e7001
public loc_7e7013
public loc_7e702c
public loc_7e7040
public loc_7e7064
public loc_7e7073
public loc_7e707d
public loc_7e709d
public loc_7e70c7
public loc_7e70d4
public loc_7e70e2
public loc_7e70ea
public loc_7e711a
public loc_7e711e
public loc_7e7126
public loc_7e712e
public loc_7e713e
public loc_7e7144
public loc_7e7163
public loc_7e717c
public loc_7e7184
.text segment byte public use32 'CODE'
sub_7e6fc0:
mov eax, dword ptr [esp + 014h]
push ebx
push ebp
push esi
cmp eax, 4
push edi
db 0Fh,087h,092h,01h,00h,00h ; ja 0x7e7163
db 0FFh,024h,085h ; jmp dword ptr [eax*4 + 0x7e7184]
dd offset loc_7e7184
loc_7e6fd8:
mov eax, dword ptr [esp + 018h]
xor ecx, ecx
mov edx, dword ptr [esp + 01Ch]
mov cl, byte ptr [eax + 0Bh]
mov esi, dword ptr [eax + 4]
mov eax, ecx
add eax, 7
sar eax, 3
cmp eax, esi
lea ecx, [eax + edx*1]
jae near ptr loc_7e717c
mov edx, ecx
sub edx, eax
sub esi, eax
loc_7e7001:
mov al, byte ptr [edx]
mov bl, byte ptr [ecx]
add bl, al
mov byte ptr [ecx], bl
inc ecx
inc edx
dec esi
jne short loc_7e7001
pop edi
pop esi
pop ebp
pop ebx
ret
loc_7e7013:
mov ecx, dword ptr [esp + 018h]
mov eax, dword ptr [esp + 01Ch]
mov esi, dword ptr [ecx + 4]
xor ecx, ecx
test esi, esi
jbe near ptr loc_7e717c
mov edi, dword ptr [esp + 020h]
loc_7e702c:
mov dl, byte ptr [ecx + edi*1]
mov bl, byte ptr [eax]
add bl, dl
mov byte ptr [eax], bl
inc eax
inc ecx
cmp ecx, esi
jb short loc_7e702c
pop edi
pop esi
pop ebp
pop ebx
ret
loc_7e7040:
mov edx, dword ptr [esp + 018h]
mov ecx, dword ptr [esp + 01Ch]
xor eax, eax
mov esi, dword ptr [esp + 020h]
mov al, byte ptr [edx + 0Bh]
mov edx, dword ptr [edx + 4]
add eax, 7
mov edi, ecx
sar eax, 3
sub edx, eax
test eax, eax
jbe short loc_7e7073
mov ebp, eax
loc_7e7064:
mov al, byte ptr [esi]
mov bl, byte ptr [ecx]
shr al, 1
add bl, al
inc esi
mov byte ptr [ecx], bl
inc ecx
dec ebp
jne short loc_7e7064
loc_7e7073:
test edx, edx
jbe near ptr loc_7e717c
mov ebp, edx
loc_7e707d:
xor eax, eax
xor edx, edx
mov al, byte ptr [edi]
mov dl, byte ptr [esi]
add eax, edx
cdq
sub eax, edx
mov dl, byte ptr [ecx]
sar eax, 1
add dl, al
inc edi
mov byte ptr [ecx], dl
inc esi
inc ecx
dec ebp
jne short loc_7e707d
pop edi
pop esi
pop ebp
pop ebx
ret
loc_7e709d:
mov eax, dword ptr [esp + 01Ch]
mov ecx, dword ptr [esp + 018h]
mov edi, eax
mov edx, eax
mov esi, dword ptr [esp + 020h]
xor eax, eax
mov al, byte ptr [ecx + 0Bh]
mov ecx, dword ptr [ecx + 4]
add eax, 7
mov dword ptr [esp + 01Ch], edi
sar eax, 3
sub ecx, eax
mov ebp, esi
test eax, eax
jbe short loc_7e70d4
loc_7e70c7:
mov bl, byte ptr [esi]
add byte ptr [edi], bl
inc esi
inc edi
dec eax
jne short loc_7e70c7
mov dword ptr [esp + 01Ch], edi
loc_7e70d4:
test ecx, ecx
jbe near ptr loc_7e717c
mov dword ptr [esp + 020h], ecx
jmp short loc_7e70ea
loc_7e70e2:
mov edx, dword ptr [esp + 024h]
mov ebp, dword ptr [esp + 014h]
loc_7e70ea:
xor eax, eax
xor ebx, ebx
mov al, byte ptr [edx]
mov bl, byte ptr [esi]
inc edx
mov edi, eax
mov dword ptr [esp + 024h], edx
xor edx, edx
mov dl, byte ptr [ebp]
mov eax, ebx
mov ecx, edi
inc esi
sub eax, edx
inc ebp
sub ecx, edx
mov dword ptr [esp + 014h], ebp
test eax, eax
jge short loc_7e711a
mov ebp, eax
neg ebp
mov dword ptr [esp + 018h], ebp
jmp short loc_7e711e
loc_7e711a:
mov dword ptr [esp + 018h], eax
loc_7e711e:
test ecx, ecx
mov ebp, ecx
jge short loc_7e7126
neg ebp
loc_7e7126:
add eax, ecx
test eax, eax
jge short loc_7e712e
neg eax
loc_7e712e:
mov ecx, dword ptr [esp + 018h]
cmp ecx, ebp
jg short loc_7e713e
cmp ecx, eax
jg short loc_7e713e
mov edx, edi
jmp short loc_7e7144
loc_7e713e:
cmp ebp, eax
jg short loc_7e7144
mov edx, ebx
loc_7e7144:
mov eax, dword ptr [esp + 01Ch]
mov bl, byte ptr [eax]
add bl, dl
mov byte ptr [eax], bl
inc eax
mov dword ptr [esp + 01Ch], eax
mov eax, dword ptr [esp + 020h]
dec eax
mov dword ptr [esp + 020h], eax
jne short loc_7e70e2
pop edi
pop esi
pop ebp
pop ebx
ret
loc_7e7163:
mov ecx, dword ptr [esp + 014h]
push offset aIgnoringBadAda
push ecx
call near ptr sub_7d3510
mov edx, dword ptr [esp + 024h]
add esp, 8
mov byte ptr [edx], 0
loc_7e717c:
pop edi
pop esi
pop ebp
pop ebx
ret
db 08Dh,049h,00h ; lea ecx, [ecx]
loc_7e7184:
dd offset loc_7e717c
dd offset loc_7e6fd8
dd offset loc_7e7013
dd offset loc_7e7040
dd offset loc_7e709d
nop
nop
nop
nop
nop
nop
nop
nop
.text ends
end
