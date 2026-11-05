.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_c87b14:byte
extern unk_c87b18:byte
extern unk_c87b30:byte
extern unk_c87b34:byte
public _sub_72F7C0
public loc_72f804
.text segment byte public use32 'CODE'
_sub_72F7C0:
mov eax, dword ptr [esp + 4]
test eax, eax
je short loc_72f804
mov ecx, dword ptr [eax - 010h]
mov edx, dword ptr ds:[unk_c87b34]
movsx eax, word ptr [eax - 0Ah]
add ecx, 010h
sub edx, ecx
mov dword ptr ds:[unk_c87b34], edx
mov edx, dword ptr ds:[unk_c87b30]
dec edx
cmp eax, -1
mov dword ptr ds:[unk_c87b30], edx
je short loc_72f804
mov edx, dword ptr ds:[unk_c87b18]
sub dword ptr [edx + eax*4], ecx
mov ecx, dword ptr ds:[unk_c87b14]
dec dword ptr [ecx + eax*4]
loc_72f804:
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
