.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_858c84:byte
public sub_499820
.text segment byte public use32 'CODE'
sub_499820:
push ecx
movsx eax, word ptr [ecx + 016h]
movsx ecx, word ptr [ecx + 014h]
db 089h,044h,024h,00h ; mov dword ptr [esp], eax
mov eax, dword ptr [esp + 8]
db 0DBh,044h,024h,00h ; fild dword ptr [esp]
db 089h,04Ch,024h,00h ; mov dword ptr [esp], ecx
fmul dword ptr ds:[unk_858c84]
db 0DBh,044h,024h,00h ; fild dword ptr [esp]
fmul dword ptr ds:[unk_858c84]
fstp dword ptr [eax]
fstp dword ptr [eax + 4]
pop ecx
ret 4
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
