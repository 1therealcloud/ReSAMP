.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern sub_833344:near
extern unk_c9d430:byte
public ___initmbctable
public loc_8334af
.text segment byte public use32 'CODE'
___initmbctable:
cmp dword ptr ds:[unk_c9d430], 0
jne short loc_8334af
push -3
call near ptr sub_833344
pop ecx
mov dword ptr ds:[unk_c9d430], 1
loc_8334af:
xor eax, eax
ret
.text ends
end
