.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_8d2fb8:byte
extern unk_8d3038:byte
public _ZN5CText12GetUpperCaseEc
public loc_69f76e
public loc_69f776
public loc_69f77c
public loc_69f784
public loc_69f798
public loc_69f7a0
public loc_69f7b1
public loc_69f7b4
public loc_69f7c4
.text segment byte public use32 'CODE'
_ZN5CText12GetUpperCaseEc:
movzx eax, byte ptr [ecx + 020h]
lea ecx, [eax - 065h]
cmp ecx, 0Eh
mov al, byte ptr [esp + 4]
db 077h,051h ; ja 0x69f7b1
db 0Fh,0B6h,089h ; movzx ecx, byte ptr [ecx + 0x69f7c4]
dd offset loc_69f7c4
db 0FFh,024h,08Dh ; jmp dword ptr [ecx*4 + 0x69f7b4]
dd offset loc_69f7b4
loc_69f76e:
cmp al, 061h
jb short loc_69f7b1
cmp al, 07Ah
ja short loc_69f7b1
loc_69f776:
sub eax, 020h
ret 4
loc_69f77c:
cmp al, 061h
jb short loc_69f784
cmp al, 07Ah
jbe short loc_69f776
loc_69f784:
cmp al, 080h
jb short loc_69f7b1
cmp al, 0FFh
ja short loc_69f7b1
movzx edx, al
mov al, byte ptr [edx + unk_8d3038]
ret 4
loc_69f798:
cmp al, 061h
jb short loc_69f7a0
cmp al, 07Ah
jbe short loc_69f776
loc_69f7a0:
cmp al, 080h
jb short loc_69f7b1
cmp al, 0FFh
ja short loc_69f7b1
movzx eax, al
mov al, byte ptr [eax + unk_8d2fb8]
loc_69f7b1:
ret 4
loc_69f7b4:
dd offset loc_69f76e
dd offset loc_69f77c
dd offset loc_69f798
dd offset loc_69f7b1
loc_69f7c4:
db 00h,01h,02h,03h,02h,03h,03h,03h,03h,03h,03h,03h,03h,03h,02h,090h
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
