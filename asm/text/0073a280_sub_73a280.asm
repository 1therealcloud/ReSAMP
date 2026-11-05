.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_c8a8b8:byte
extern unk_c8a8bc:byte
public sub_73a280
public loc_73a29a
.text segment byte public use32 'CODE'
sub_73a280:
mov al, byte ptr [esp + 4]
test al, al
movsx eax, word ptr [ecx + 06Ch]
je short loc_73a29a
lea eax, [eax + eax*2]
mov ax, word ptr [eax*8 + unk_c8a8bc]
ret 4
loc_73a29a:
lea ecx, [eax + eax*2]
mov ax, word ptr [ecx*8 + unk_c8a8b8]
ret 4
db 090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
