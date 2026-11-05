.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_b73176:byte
extern unk_b733e6:byte
public CPad__IsTabJustPressed
public loc_744daa
.text segment byte public use32 'CODE'
CPad__IsTabJustPressed:
cmp word ptr ds:[unk_b733e6], 0
je short loc_744daa
cmp word ptr ds:[unk_b73176], 0
jne short loc_744daa
mov eax, 1
ret
loc_744daa:
xor eax, eax
ret
db 090h,090h,090h
.text ends
end
