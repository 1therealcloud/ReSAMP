.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern sub_66d550:near
public sub_670a70
public loc_670a88
public loc_670a9a
public loc_670a9e
public loc_670aa9
public loc_670ac5
public loc_670ace
public loc_670ad4
public loc_670ad9
public loc_670aec
.text segment byte public use32 'CODE'
sub_670a70:
push esi
mov esi, ecx
mov ecx, dword ptr [esi + 01Ch]
mov edx, dword ptr [ecx]
test edx, edx
mov eax, 0C8h
jne short loc_670a88
mov eax, 0516h
pop esi
ret
loc_670a88:
push ebx
movsx ebx, word ptr [esi + 012h]
push edi
lea edi, [ebx + 1]
cmp edi, edx
jge short loc_670a9e
mov eax, 0384h
loc_670a9a:
pop edi
pop ebx
pop esi
ret
loc_670a9e:
jne short loc_670aa9
pop edi
pop ebx
mov eax, 0387h
pop esi
ret
loc_670aa9:
cmp ebx, edx
jne short loc_670a9a
movsx edx, word ptr [esi + 0Ch]
inc word ptr [esi + 0Eh]
cmp edx, 3
mov di, word ptr [esi + 0Eh]
ja short loc_670a9a
db 0FFh,024h,095h ; jmp dword ptr [edx*4 + 0x670aec]
dd offset loc_670aec
loc_670ac5:
pop edi
pop ebx
mov eax, 0516h
pop esi
ret
loc_670ace:
cmp di, 1
jne short loc_670ac5
loc_670ad4:
call near ptr sub_66d550
loc_670ad9:
pop edi
pop ebx
mov word ptr [esi + 012h], 0
mov ecx, esi
pop esi
db 0E9h,087h,0FFh,0FFh,0FFh ; jmp 0x670a70
db 08Dh,049h,00h ; lea ecx, [ecx]
loc_670aec:
dd offset loc_670ac5
dd offset loc_670ace
dd offset loc_670ad4
dd offset loc_670ad9
nop
nop
nop
nop
.text ends
end
