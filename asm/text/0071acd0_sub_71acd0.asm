.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_c71b58:byte
extern unk_c71bd8:byte
public sub_71acd0
public loc_71aceb
.text segment byte public use32 'CODE'
sub_71acd0:
mov eax, dword ptr ds:[unk_c71bd8]
cmp eax, 01Fh
jae short loc_71aceb
mov ecx, dword ptr [esp + 4]
mov dword ptr [eax*4 + unk_c71b58], ecx
inc eax
mov dword ptr ds:[unk_c71bd8], eax
loc_71aceb:
ret
db 090h,090h,090h,090h
.text ends
end
