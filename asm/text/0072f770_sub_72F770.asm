.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_c87b14:byte
extern unk_c87b18:byte
extern unk_c87b30:byte
extern unk_c87b34:byte
public _sub_72F770
public loc_72f7b0
.text segment byte public use32 'CODE'
_sub_72F770:
mov eax, dword ptr [esp + 4]
mov ecx, dword ptr [eax - 010h]
mov edx, dword ptr ds:[unk_c87b34]
movsx eax, word ptr [eax - 0Ah]
add ecx, 010h
add edx, ecx
mov dword ptr ds:[unk_c87b34], edx
mov edx, dword ptr ds:[unk_c87b30]
inc edx
cmp eax, -1
mov dword ptr ds:[unk_c87b30], edx
je short loc_72f7b0
mov edx, dword ptr ds:[unk_c87b18]
add dword ptr [edx + eax*4], ecx
mov ecx, dword ptr ds:[unk_c87b14]
inc dword ptr [ecx + eax*4]
loc_72f7b0:
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
