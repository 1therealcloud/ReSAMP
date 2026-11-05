.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_c71a79:byte
extern unk_c71a7a:byte
public _ZN5CFont14SetOrientationEh
public loc_71962f
public loc_71963c
public loc_719649
.text segment byte public use32 'CODE'
_ZN5CFont14SetOrientationEh:
movzx eax, byte ptr [esp + 4]
xor ecx, ecx
sub eax, ecx
je short loc_71963c
dec eax
je short loc_71962f
dec eax
jne short loc_719649
mov byte ptr ds:[unk_c71a79], cl
mov byte ptr ds:[unk_c71a7a], 1
ret
loc_71962f:
mov byte ptr ds:[unk_c71a79], cl
mov byte ptr ds:[unk_c71a7a], cl
ret
loc_71963c:
mov byte ptr ds:[unk_c71a79], 1
mov byte ptr ds:[unk_c71a7a], cl
loc_719649:
ret
db 090h,090h,090h,090h,090h,090h
.text ends
end
