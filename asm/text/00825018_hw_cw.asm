.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public __hw_cw
public loc_825020
public loc_825028
public loc_825030
public loc_825038
public loc_825040
public loc_82504b
public loc_825073
public loc_82507a
public loc_82507f
public loc_825095
public loc_825097
public loc_8250a5
.text segment byte public use32 'CODE'
__hw_cw:
xor eax, eax
test bl, 010h
je short loc_825020
inc eax
loc_825020:
test bl, 8
je short loc_825028
or eax, 4
loc_825028:
test bl, 4
je short loc_825030
or eax, 8
loc_825030:
test bl, 2
je short loc_825038
or eax, 010h
loc_825038:
test bl, 1
je short loc_825040
or eax, 020h
loc_825040:
test ebx, 080000h
je short loc_82504b
or eax, 2
loc_82504b:
mov ecx, ebx
mov edx, 0300h
and ecx, edx
push esi
mov esi, 0200h
je short loc_82507f
cmp ecx, 0100h
je short loc_82507a
cmp ecx, esi
je short loc_825073
cmp ecx, edx
jne short loc_82507f
or eax, 0C00h
jmp short loc_82507f
loc_825073:
or eax, 0800h
jmp short loc_82507f
loc_82507a:
or eax, 0400h
loc_82507f:
mov ecx, ebx
and ecx, 030000h
je short loc_825095
cmp ecx, 010000h
jne short loc_825097
or eax, esi
jmp short loc_825097
loc_825095:
or eax, edx
loc_825097:
test ebx, 040000h
pop esi
je short loc_8250a5
or eax, 01000h
loc_8250a5:
ret
.text ends
end
