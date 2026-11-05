.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_858b8c:byte
extern unk_858eec:byte
public sub_44db00
public loc_44db29
public loc_44db46
.text segment byte public use32 'CODE'
sub_44db00:
push ecx
mov al, byte ptr [ecx + 0Bh]
mov dl, al
and dl, 7
jne short loc_44db29
shr al, 3
and al, 7
movzx eax, al
db 089h,044h,024h,00h ; mov dword ptr [esp], eax
db 0DBh,044h,024h,00h ; fild dword ptr [esp]
fmul dword ptr ds:[unk_858b8c]
fsubr dword ptr ds:[unk_858b8c]
pop ecx
ret
loc_44db29:
test al, 038h
jne short loc_44db46
movzx ecx, dl
db 089h,04Ch,024h,00h ; mov dword ptr [esp], ecx
db 0DBh,044h,024h,00h ; fild dword ptr [esp]
fmul dword ptr ds:[unk_858b8c]
fsubr dword ptr ds:[unk_858b8c]
pop ecx
ret
loc_44db46:
movzx edx, byte ptr [ecx + 0Ah]
db 089h,054h,024h,00h ; mov dword ptr [esp], edx
db 0DBh,044h,024h,00h ; fild dword ptr [esp]
fmul dword ptr ds:[unk_858eec]
fadd dword ptr ds:[unk_858b8c]
pop ecx
ret
.text ends
end
