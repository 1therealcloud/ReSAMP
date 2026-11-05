.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_c71a94:byte
extern unk_c71a95:byte
public _ZN5CFont12SetFontStyleEh
public loc_7194ad
public loc_7194ba
.text segment byte public use32 'CODE'
_ZN5CFont12SetFontStyleEh:
mov cl, byte ptr [esp + 4]
movzx eax, cl
sub eax, 2
je short loc_7194ba
dec eax
je short loc_7194ad
mov byte ptr ds:[unk_c71a94], cl
mov byte ptr ds:[unk_c71a95], 0
ret
loc_7194ad:
mov al, 1
mov byte ptr ds:[unk_c71a94], al
mov byte ptr ds:[unk_c71a95], al
ret
loc_7194ba:
mov byte ptr ds:[unk_c71a94], 0
mov byte ptr ds:[unk_c71a95], 2
ret
db 090h,090h,090h,090h,090h,090h,090h
.text ends
end
