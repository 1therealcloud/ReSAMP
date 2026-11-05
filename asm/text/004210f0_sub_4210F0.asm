.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_858eac:byte
public _sub_4210F0
.text segment byte public use32 'CODE'
_sub_4210F0:
push ecx
movsx eax, word ptr [ecx + 6]
db 089h,044h,024h,00h ; mov dword ptr [esp], eax
db 0DBh,044h,024h,00h ; fild dword ptr [esp]
fmul dword ptr ds:[unk_858eac]
pop ecx
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
