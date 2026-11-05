.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_8e3160:byte
extern unknown_libname_51:near
public sub_82a7e0
public loc_82a802
public loc_82a803
.text segment byte public use32 'CODE'
sub_82a7e0:
pop eax
ftst
wait
fnstsw word ptr [ebp - 0A0h]
wait
test byte ptr [ebp - 09Fh], 1
jne short loc_82a803
fstp st(0)
fld tbyte ptr ds:[unk_8e3160]
or ch, ch
je short loc_82a802
fchs
loc_82a802:
ret
loc_82a803:
mov byte ptr [ebp - 090h], 4
jmp near ptr unknown_libname_51
.text ends
end
