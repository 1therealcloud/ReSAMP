.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN15CAEAudioUtility10AudioLog10Ef:near
extern _ZN15CAEAudioUtility18GetPiecewiseLinearEfsPA2_f:near
extern fOne:byte
extern fZero:byte
extern g_blendDist_:byte
extern unk_85862c:byte
extern unk_862cd8:byte
extern unk_8cbbf4:byte
extern unk_8cbc14:byte
extern unk_8cbc40:byte
extern unk_8cbc44:byte
extern unk_8cc114:byte
extern unk_b6ba2c:byte
public sub_4f53d0
public loc_4f5415
public loc_4f542a
public loc_4f5461
public loc_4f548b
public loc_4f54a7
public loc_4f54c1
public loc_4f54d9
.text segment byte public use32 'CODE'
sub_4f53d0:
fld dword ptr [esp + 4]
push esi
fsub dword ptr ds:[unk_8cbbf4]
mov esi, ecx
fld dword ptr ds:[fOne]
fsub dword ptr ds:[unk_8cbbf4]
fdivp st(1), st(0)
fcom dword ptr ds:[fOne]
fnstsw ax
test ah, 5
jp short loc_4f5415
fld st(0)
fld dword ptr ds:[fZero]
fcomp st(1)
fnstsw ax
fstp st(0)
test ah, 041h
jne short loc_4f5415
fstp st(0)
fld dword ptr ds:[fZero]
jmp short loc_4f542a
loc_4f5415:
fcom dword ptr ds:[fOne]
fnstsw ax
test ah, 5
jnp short loc_4f542a
fstp st(0)
fld dword ptr ds:[fOne]
loc_4f542a:
fld dword ptr ds:[unk_b6ba2c]
mov al, byte ptr [esi + 0A9h]
cmp al, 2
fmul st(0), st(1)
fadd dword ptr ds:[unk_8cbc14]
fstp dword ptr [esp + 8]
fstp st(0)
jne short loc_4f548b
fld dword ptr [esp + 0Ch]
fcomp qword ptr ds:[unk_862cd8]
fnstsw ax
test ah, 041h
jne short loc_4f5461
fld dword ptr ds:[fZero]
jmp short loc_4f54a7
loc_4f5461:
mov eax, dword ptr [esp + 0Ch]
push offset unk_8cc114
push 5
push eax
call near ptr _ZN15CAEAudioUtility18GetPiecewiseLinearEfsPA2_f
fstp dword ptr [esp + 018h]
mov ecx, dword ptr [esp + 018h]
push ecx
call near ptr _ZN15CAEAudioUtility10AudioLog10Ef
fmul dword ptr ds:[g_blendDist_]
add esp, 010h
jmp short loc_4f54a7
loc_4f548b:
fld dword ptr ds:[fOne]
push ecx
fsub dword ptr [esp + 010h]
fstp dword ptr [esp]
call near ptr _ZN15CAEAudioUtility10AudioLog10Ef
fmul dword ptr ds:[unk_85862c]
add esp, 4
loc_4f54a7:
mov eax, dword ptr [esi + 4]
test byte ptr [eax + 042Bh], 040h
je short loc_4f54c1
fld dword ptr [esp + 8]
fsub dword ptr ds:[unk_8cbc44]
fstp dword ptr [esp + 8]
loc_4f54c1:
mov ecx, dword ptr [eax + 04C8h]
test ecx, ecx
je short loc_4f54d9
fld dword ptr ds:[unk_8cbc40]
fadd dword ptr [esp + 8]
fstp dword ptr [esp + 8]
loc_4f54d9:
fadd dword ptr [esi + 0A0h]
pop esi
fadd dword ptr [esp + 4]
ret 8
db 090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
