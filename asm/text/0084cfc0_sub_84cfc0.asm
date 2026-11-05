.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_8cbc8c:byte
extern unk_b6ba4c:byte
extern unk_b6ba54:byte
public sub_84cfc0
.text segment byte public use32 'CODE'
sub_84cfc0:
push ecx
movsx eax, word ptr ds:[unk_8cbc8c]
db 089h,044h,024h,00h ; mov dword ptr [esp], eax
db 0DBh,044h,024h,00h ; fild dword ptr [esp]
fdivr dword ptr ds:[unk_b6ba4c]
fstp dword ptr ds:[unk_b6ba54]
pop ecx
ret
db 090h,090h
.text ends
end
