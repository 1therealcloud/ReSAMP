.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN15CAEAudioUtility18GetPiecewiseLinearEfsPA2_f:near
extern fOne:byte
extern fZero:byte
extern unk_862cd8:byte
extern unk_8cbbf4:byte
extern unk_8cbc0c:byte
extern unk_8cbc48:byte
extern unk_8cc13c:byte
extern unk_b6ba28:byte
public sub_4f54f0
public loc_4f5535
public loc_4f554a
public loc_4f558f
public loc_4f5595
public loc_4f55b0
.text segment byte public use32 'CODE'
sub_4f54f0:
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
jp short loc_4f5535
fld st(0)
fld dword ptr ds:[fZero]
fcomp st(1)
fnstsw ax
fstp st(0)
test ah, 041h
jne short loc_4f5535
fstp st(0)
fld dword ptr ds:[fZero]
jmp short loc_4f554a
loc_4f5535:
fcom dword ptr ds:[fOne]
fnstsw ax
test ah, 5
jnp short loc_4f554a
fstp st(0)
fld dword ptr ds:[fOne]
loc_4f554a:
fld dword ptr ds:[unk_b6ba28]
mov al, byte ptr [esi + 0A9h]
cmp al, 2
fmul st(0), st(1)
fadd dword ptr ds:[unk_8cbc0c]
fstp dword ptr [esp + 8]
fstp st(0)
jne short loc_4f558f
fld dword ptr [esp + 0Ch]
fcomp qword ptr ds:[unk_862cd8]
fnstsw ax
test ah, 041h
je short loc_4f558f
mov eax, dword ptr [esp + 0Ch]
push offset unk_8cc13c
push 5
push eax
call near ptr _ZN15CAEAudioUtility18GetPiecewiseLinearEfsPA2_f
add esp, 0Ch
jmp short loc_4f5595
loc_4f558f:
fld dword ptr ds:[fOne]
loc_4f5595:
mov ecx, dword ptr [esi + 4]
test byte ptr [ecx + 042Bh], 040h
pop esi
je short loc_4f55b0
fld dword ptr ds:[unk_8cbc48]
fmul dword ptr [esp + 4]
fstp dword ptr [esp + 4]
loc_4f55b0:
fmul dword ptr [esp + 4]
ret 8
db 090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
