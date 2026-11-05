.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public sub_7d8490
public loc_7d84ab
public loc_7d84b7
public loc_7d84c3
public loc_7d84cf
public loc_7d84db
public loc_7d84df
public loc_7d84e8
public loc_7d84f8
public loc_7d84fc
.text segment byte public use32 'CODE'
sub_7d8490:
push esi
push edi
mov edi, dword ptr [esp + 010h]
test edi, edi
db 074h,05Eh ; je 0x7d84f8
mov eax, dword ptr [esp + 0Ch]
dec eax
cmp eax, 7
db 077h,037h ; ja 0x7d84db
db 0FFh,024h,085h ; jmp dword ptr [eax*4 + 0x7d84fc]
dd offset loc_7d84fc
loc_7d84ab:
mov edx, 2
mov esi, 0FFh
jmp short loc_7d84df
loc_7d84b7:
mov edx, 4
mov esi, 055h
jmp short loc_7d84df
loc_7d84c3:
mov edx, 010h
mov esi, 011h
jmp short loc_7d84df
loc_7d84cf:
mov edx, 0100h
mov esi, 1
jmp short loc_7d84df
loc_7d84db:
xor edx, edx
xor esi, esi
loc_7d84df:
xor ecx, ecx
test edx, edx
jle short loc_7d84f8
lea eax, [edi + 2]
loc_7d84e8:
mov byte ptr [eax - 2], cl
mov byte ptr [eax - 1], cl
mov byte ptr [eax], cl
add eax, 3
add ecx, esi
dec edx
jne short loc_7d84e8
loc_7d84f8:
pop edi
pop esi
ret
nop
loc_7d84fc:
dd offset loc_7d84ab
dd offset loc_7d84b7
dd offset loc_7d84db
dd offset loc_7d84c3
dd offset loc_7d84db
dd offset loc_7d84db
dd offset loc_7d84db
dd offset loc_7d84cf
nop
nop
nop
nop
.text ends
end
