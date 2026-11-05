.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern fOne:byte
extern unk_858620:byte
public _sub_6D4090
public loc_6d40b3
public loc_6d40cf
.text segment byte public use32 'CODE'
_sub_6D4090:
push ecx
mov eax, dword ptr [ecx + 0594h]
cmp eax, 4
jne short loc_6d40b3
movzx eax, byte ptr [ecx + 09D8h]
db 089h,044h,024h,00h ; mov dword ptr [esp], eax
db 0DBh,044h,024h,00h ; fild dword ptr [esp]
fmul dword ptr ds:[unk_858620]
pop ecx
ret
loc_6d40b3:
cmp eax, 3
jne short loc_6d40cf
movzx ecx, byte ptr [ecx + 0A10h]
db 089h,04Ch,024h,00h ; mov dword ptr [esp], ecx
db 0DBh,044h,024h,00h ; fild dword ptr [esp]
fmul dword ptr ds:[unk_858620]
pop ecx
ret
loc_6d40cf:
fld dword ptr ds:[fOne]
pop ecx
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
