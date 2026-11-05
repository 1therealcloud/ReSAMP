.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_872ce8:byte
public sub_743d50
.text segment byte public use32 'CODE'
sub_743d50:
push ecx
mov eax, dword ptr [ecx + 030h]
add eax, 2
db 089h,044h,024h,00h ; mov dword ptr [esp], eax
db 0DBh,044h,024h,00h ; fild dword ptr [esp]
fmul dword ptr [ecx + 8]
fmul dword ptr ds:[unk_872ce8]
pop ecx
ret
db 090h,090h,090h,090h,090h,090h
.text ends
end
