.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern sub_82a871:near
extern unk_8e3160:byte
extern unk_8e316a:byte
extern unknown_libname_52:near
public unknown_libname_76
public loc_82a78f
public loc_82a7b7
public loc_82a7b8
.text segment byte public use32 'CODE'
unknown_libname_76:
fldln2
fxch st(1)
ftst
wait
fnstsw word ptr [ebp - 0A0h]
wait
test byte ptr [ebp - 09Fh], 041h
db 075h,0D2h ; jne 0x82a743
fyl2x
ret
mov byte ptr [ebp - 090h], 2
fstp st(0)
fld tbyte ptr ds:[unk_8e316a]
ret
or cl, cl
db 075h,053h ; jne 0x82a7db
ret
fldlg2
jmp short loc_82a78f
fldln2
loc_82a78f:
fxch st(1)
or cl, cl
db 075h,0AEh ; jne 0x82a743
fyl2x
ret
jmp near ptr unknown_libname_52
call near ptr sub_82a871
fstp st(0)
fstp st(0)
or cl, cl
jne short loc_82a7b8
fldz
cmp eax, 1
jne short loc_82a7b7
or ch, ch
je short loc_82a7b7
fchs
loc_82a7b7:
ret
loc_82a7b8:
mov byte ptr [ebp - 090h], 2
fld tbyte ptr ds:[unk_8e3160]
cmp eax, 1
jne short loc_82a7b7
or ch, ch
je short loc_82a7b7
fchs
jmp short loc_82a7b7
fstp st(0)
.text ends
end
