.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN6CStats13IncrementStatEtf:near
extern _ZN6CStats20CheckForStatsMessageEb:near
extern fZero:byte
extern unk_858c4c:byte
extern unk_858f84:byte
extern unk_b790b4:byte
extern unk_b793d4:byte
public _ZN6CStats31ProcessReactionStatsOnIncrementEh
public loc_55b916
public loc_55b94a
public loc_55b955
public loc_55b97d
public loc_55b97f
.text segment byte public use32 'CODE'
_ZN6CStats31ProcessReactionStatsOnIncrementEh:
movzx eax, byte ptr [esp + 4]
sub eax, 016h
je short loc_55b916
sub eax, 08Fh
je short loc_55b955
sub eax, 03Ch
jne short loc_55b97f
loc_55b916:
fild dword ptr ds:[unk_b790b4]
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 5
jp short loc_55b97f
fld dword ptr ds:[unk_b793d4]
fsub dword ptr ds:[unk_858f84]
fcom dword ptr ds:[fZero]
fnstsw ax
test ah, 041h
je short loc_55b94a
fstp st(0)
fld dword ptr ds:[fZero]
loc_55b94a:
fstp dword ptr ds:[unk_b793d4]
jmp near ptr _ZN6CStats20CheckForStatsMessageEb
loc_55b955:
fild dword ptr ds:[unk_b790b4]
fcom dword ptr ds:[unk_858c4c]
fnstsw ax
test ah, 041h
jne short loc_55b97d
fsub dword ptr ds:[unk_858c4c]
push ecx
fstp dword ptr [esp]
push 015h
call near ptr _ZN6CStats13IncrementStatEtf
add esp, 8
ret
loc_55b97d:
fstp st(0)
loc_55b97f:
ret
.text ends
end
