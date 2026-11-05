.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN15CAEAudioUtility10AudioLog10Ef:near
extern unk_85862c:byte
extern unk_859014:byte
extern unk_862ce0:byte
extern unk_862ce4:byte
extern unk_862ce8:byte
public sub_4f6150
public loc_4f61a1
public loc_4f61a7
public loc_4f61c7
.text segment byte public use32 'CODE'
sub_4f6150:
mov ecx, dword ptr [esp + 4]
fld dword ptr [ecx + 058h]
fld dword ptr [ecx + 054h]
fld dword ptr [ecx + 050h]
fld st(0)
fmul st(0), st(1)
fld st(2)
fmul st(0), st(3)
faddp st(1), st(0)
fld st(3)
fmul st(0), st(4)
faddp st(1), st(0)
fcomp dword ptr ds:[unk_862ce8]
fstp st(0)
fnstsw ax
fstp st(0)
test ah, 5
fstp st(0)
jp short loc_4f61a1
fld dword ptr [ecx + 058h]
fld dword ptr [ecx + 054h]
fld dword ptr [ecx + 050h]
fld st(0)
fmul st(0), st(1)
fld st(2)
fmul st(0), st(3)
faddp st(1), st(0)
fld st(3)
fmul st(0), st(4)
faddp st(1), st(0)
fstp st(3)
fstp st(0)
fstp st(0)
jmp short loc_4f61a7
loc_4f61a1:
fld dword ptr ds:[unk_862ce8]
loc_4f61a7:
fmul dword ptr ds:[unk_862ce4]
fst dword ptr [esp + 4]
fcomp dword ptr ds:[unk_862ce0]
fnstsw ax
test ah, 5
jp short loc_4f61c7
fld dword ptr ds:[unk_859014]
ret 4
loc_4f61c7:
mov eax, dword ptr [esp + 4]
push eax
call near ptr _ZN15CAEAudioUtility10AudioLog10Ef
fmul dword ptr ds:[unk_85862c]
add esp, 4
ret 4
db 090h,090h,090h
.text ends
end
