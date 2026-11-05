.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_858c48:byte
public sub_667310
.text segment byte public use32 'CODE'
sub_667310:
sub esp, 010h
movsx eax, word ptr [ecx + 8]
movsx edx, word ptr [ecx + 0Ah]
db 089h,044h,024h,00h ; mov dword ptr [esp], eax
movsx eax, word ptr [ecx + 0Ch]
db 0DBh,044h,024h,00h ; fild dword ptr [esp]
mov ecx, dword ptr [esp + 014h]
db 089h,054h,024h,00h ; mov dword ptr [esp], edx
fmul dword ptr ds:[unk_858c48]
fstp dword ptr [esp + 4]
db 0DBh,044h,024h,00h ; fild dword ptr [esp]
mov edx, dword ptr [esp + 4]
db 089h,044h,024h,00h ; mov dword ptr [esp], eax
mov dword ptr [ecx], edx
fmul dword ptr ds:[unk_858c48]
fstp dword ptr [esp + 8]
db 0DBh,044h,024h,00h ; fild dword ptr [esp]
mov eax, dword ptr [esp + 8]
mov dword ptr [ecx + 4], eax
fmul dword ptr ds:[unk_858c48]
fstp dword ptr [esp + 0Ch]
mov edx, dword ptr [esp + 0Ch]
mov dword ptr [ecx + 8], edx
add esp, 010h
ret 4
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
