.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern octTreePool:byte
extern unk_bc12e8:byte
extern unk_bc12f0:byte
public _ZN8COctTreedlEPv
public loc_5a7454
.text segment byte public use32 'CODE'
_ZN8COctTreedlEPv:
mov edx, dword ptr ds:[octTreePool]
mov ecx, dword ptr [esp + 4]
sub ecx, edx
mov eax, 066666667h
imul ecx
sar edx, 4
mov eax, edx
shr eax, 01Fh
add edx, eax
mov eax, dword ptr ds:[unk_bc12e8]
or byte ptr [eax + edx*1], 080h
cmp edx, dword ptr ds:[unk_bc12f0]
jge short loc_5a7454
mov dword ptr ds:[unk_bc12f0], edx
loc_5a7454:
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
