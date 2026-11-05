.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_96eab8:byte
extern unk_96ef80:byte
extern unk_96ef84:byte
extern unk_96ef88:byte
extern unk_96f031:byte
public sub_44de80
public loc_44deb0
public loc_44debf
.text segment byte public use32 'CODE'
sub_44de80:
mov eax, dword ptr [esp + 4]
mov dword ptr ds:[unk_96ef88], eax
xor eax, eax
push esi
mov byte ptr ds:[unk_96f031], 1
mov dword ptr ds:[unk_96ef80], eax
mov dword ptr ds:[unk_96eab8], eax
mov dword ptr ds:[unk_96ef84], eax
mov esi, dword ptr [ecx + 03548h]
or edx, 0FFFFFFFFh
cmp esi, edx
je short loc_44debf
nop
loc_44deb0:
inc eax
mov dword ptr ds:[unk_96ef84], eax
cmp dword ptr [ecx + eax*4 + 03548h], edx
jne short loc_44deb0
loc_44debf:
pop esi
ret 4
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
