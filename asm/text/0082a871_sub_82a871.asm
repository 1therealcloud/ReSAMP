.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern __powhlp:near
extern unk_8e3192:byte
extern unknown_libname_60:near
public sub_82a871
public loc_82a896
public loc_82a897
public loc_82a89e
public loc_82a8d6
.text segment byte public use32 'CODE'
sub_82a871:
fld st(0)
frndint
fcomp st(1)
wait
fnstsw ax
sahf
jne short loc_82a897
fld st(0)
fmul qword ptr ds:[unk_8e3192]
fld st(0)
frndint
fcompp
wait
fnstsw ax
sahf
je short loc_82a89e
mov eax, 1
loc_82a896:
ret
loc_82a897:
mov eax, 0
jmp short loc_82a896
loc_82a89e:
mov eax, 2
jmp short loc_82a896
push esi
sub esp, 074h
mov esi, esp
push esi
sub esp, 8
fstp qword ptr [esp]
sub esp, 8
fstp qword ptr [esp]
wait
fnsave dword ptr [esi + 8]
call near ptr __powhlp
add esp, 014h
frstor dword ptr [esi + 8]
fld qword ptr [esi]
add esp, 074h
pop esi
test eax, eax
je short loc_82a8d6
jmp near ptr unknown_libname_60
loc_82a8d6:
ret
.text ends
end
