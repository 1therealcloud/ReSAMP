.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_8e36a8:byte
extern unk_8e36b4:byte
public __set_statfp
public loc_82e8e1
public loc_82e8f7
public loc_82e907
public loc_82e915
public loc_82e921
.text segment byte public use32 'CODE'
__set_statfp:
push ecx
push ecx
mov cl, byte ptr [esp + 0Ch]
test cl, 1
je short loc_82e8e1
fld tbyte ptr ds:[unk_8e36a8]
fistp dword ptr [esp + 0Ch]
wait
loc_82e8e1:
test cl, 8
je short loc_82e8f7
wait
fnstsw ax
fld tbyte ptr ds:[unk_8e36a8]
db 0DDh,05Ch,024h,00h ; fstp qword ptr [esp]
wait
wait
fnstsw ax
loc_82e8f7:
test cl, 010h
je short loc_82e907
fld tbyte ptr ds:[unk_8e36b4]
db 0DDh,05Ch,024h,00h ; fstp qword ptr [esp]
wait
loc_82e907:
test cl, 4
je short loc_82e915
fldz
fld1
fdivrp st(1), st(0)
fstp st(0)
wait
loc_82e915:
test cl, 020h
je short loc_82e921
fldpi
db 0DDh,05Ch,024h,00h ; fstp qword ptr [esp]
wait
loc_82e921:
pop ecx
pop ecx
ret
.text ends
end
