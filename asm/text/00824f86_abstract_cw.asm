.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public __abstract_cw
public loc_824f90
public loc_824f98
public loc_824fa0
public loc_824fa8
public loc_824fb0
public loc_824fba
public loc_824fed
public loc_824ff1
public loc_824ff6
public loc_825005
public loc_82500a
public loc_825017
.text segment byte public use32 'CODE'
__abstract_cw:
xor eax, eax
test bl, 1
je short loc_824f90
push 010h
pop eax
loc_824f90:
test bl, 4
je short loc_824f98
or eax, 8
loc_824f98:
test bl, 8
je short loc_824fa0
or eax, 4
loc_824fa0:
test bl, 010h
je short loc_824fa8
or eax, 2
loc_824fa8:
test bl, 020h
je short loc_824fb0
or eax, 1
loc_824fb0:
test bl, 2
je short loc_824fba
or eax, 080000h
loc_824fba:
push ebp
movzx edx, bx
push esi
mov ecx, edx
mov esi, 0C00h
and ecx, esi
push edi
mov edi, 0300h
mov ebp, 0200h
je short loc_824ff6
cmp ecx, 0400h
je short loc_824ff1
cmp ecx, 0800h
je short loc_824fed
cmp ecx, esi
jne short loc_824ff6
or eax, edi
jmp short loc_824ff6
loc_824fed:
or eax, ebp
jmp short loc_824ff6
loc_824ff1:
or eax, 0100h
loc_824ff6:
and edx, edi
je short loc_825005
cmp edx, ebp
jne short loc_82500a
or eax, 010000h
jmp short loc_82500a
loc_825005:
or eax, 020000h
loc_82500a:
test bh, 010h
pop edi
pop esi
pop ebp
je short loc_825017
or eax, 040000h
loc_825017:
ret
.text ends
end
