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
extern unk_858ca4:byte
extern unk_862cd0:byte
extern unk_8cbbf0:byte
extern unk_8cbc00:byte
extern unk_8cbc40:byte
extern unk_8cbc44:byte
extern unk_8cc0c4:byte
extern unk_b6ba24:byte
public sub_4f51f0
public loc_4f520e
public loc_4f5242
public loc_4f5257
public loc_4f529f
public loc_4f52b8
public loc_4f52cb
public loc_4f52e5
public loc_4f52fd
.text segment byte public use32 'CODE'
sub_4f51f0:
push esi
mov esi, ecx
mov eax, dword ptr [esi + 4]
cmp word ptr [eax + 022h], 01C9h
jne short loc_4f520e
fld dword ptr ds:[unk_8cbc00]
pop esi
fsub dword ptr ds:[unk_858ca4]
ret 8
loc_4f520e:
fld dword ptr [esp + 8]
fdiv dword ptr ds:[unk_8cbbf0]
fcom dword ptr ds:[fOne]
fnstsw ax
test ah, 5
jp short loc_4f5242
fld st(0)
fld dword ptr ds:[fZero]
fcomp st(1)
fnstsw ax
fstp st(0)
test ah, 041h
jne short loc_4f5242
fstp st(0)
fld dword ptr ds:[fZero]
jmp short loc_4f5257
loc_4f5242:
fcom dword ptr ds:[fOne]
fnstsw ax
test ah, 5
jnp short loc_4f5257
fstp st(0)
fld dword ptr ds:[fOne]
loc_4f5257:
fld dword ptr ds:[unk_b6ba24]
mov al, byte ptr [esi + 0A9h]
cmp al, 2
fmul st(0), st(1)
fadd dword ptr ds:[unk_8cbc00]
fstp dword ptr [esp + 8]
fstp st(0)
jne short loc_4f529f
mov ecx, dword ptr [esp + 0Ch]
push offset unk_8cc0c4
push 5
push ecx
call near ptr _ZN15CAEAudioUtility18GetPiecewiseLinearEfsPA2_f
fstp dword ptr [esp + 018h]
mov edx, dword ptr [esp + 018h]
push edx
call near ptr _ZN15CAEAudioUtility10AudioLog10Ef
fmul dword ptr ds:[g_blendDist_]
add esp, 010h
jmp short loc_4f52cb
loc_4f529f:
fld dword ptr [esp + 0Ch]
fcomp dword ptr ds:[unk_862cd0]
fnstsw ax
test ah, 041h
jne short loc_4f52b8
fld dword ptr ds:[fZero]
jmp short loc_4f52cb
loc_4f52b8:
mov eax, dword ptr [esp + 0Ch]
push eax
call near ptr _ZN15CAEAudioUtility10AudioLog10Ef
fmul dword ptr ds:[unk_85862c]
add esp, 4
loc_4f52cb:
mov eax, dword ptr [esi + 4]
test byte ptr [eax + 042Bh], 040h
je short loc_4f52e5
fld dword ptr [esp + 8]
fsub dword ptr ds:[unk_8cbc44]
fstp dword ptr [esp + 8]
loc_4f52e5:
mov ecx, dword ptr [eax + 04C8h]
test ecx, ecx
je short loc_4f52fd
fld dword ptr ds:[unk_8cbc40]
fadd dword ptr [esp + 8]
fstp dword ptr [esp + 8]
loc_4f52fd:
fadd dword ptr [esi + 0A0h]
pop esi
fadd dword ptr [esp + 4]
ret 8
db 090h,090h,090h,090h,090h
.text ends
end
