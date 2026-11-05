.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_858bfc:byte
public _sub_411610
.text segment byte public use32 'CODE'
_sub_411610:
push ecx
movsx eax, word ptr [ecx]
db 089h,044h,024h,00h ; mov dword ptr [esp], eax
mov eax, dword ptr [esp + 8]
db 0DBh,044h,024h,00h ; fild dword ptr [esp]
fmul dword ptr ds:[unk_858bfc]
fstp dword ptr [eax]
movsx edx, word ptr [ecx + 2]
mov dword ptr [esp + 8], edx
fild dword ptr [esp + 8]
fmul dword ptr ds:[unk_858bfc]
fstp dword ptr [eax + 4]
movsx ecx, word ptr [ecx + 4]
mov dword ptr [esp + 8], ecx
fild dword ptr [esp + 8]
fmul dword ptr ds:[unk_858bfc]
fstp dword ptr [eax + 8]
pop ecx
ret 4
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
