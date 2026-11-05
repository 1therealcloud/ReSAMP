.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN15CAEAudioUtility18GetPiecewiseLinearEfsPA2_f:near
extern fOne:byte
extern fZero:byte
extern unk_8cbbf0:byte
extern unk_8cbbf8:byte
extern unk_8cbc48:byte
extern unk_8cc0ec:byte
extern unk_b6ba20:byte
public sub_4f5310
public loc_4f5328
public loc_4f535c
public loc_4f5371
public loc_4f53a5
public loc_4f53ab
public loc_4f53c5
.text segment byte public use32 'CODE'
sub_4f5310:
push esi
mov esi, ecx
mov eax, dword ptr [esi + 4]
cmp word ptr [eax + 022h], 01C9h
jne short loc_4f5328
fld dword ptr ds:[fOne]
pop esi
ret 8
loc_4f5328:
fld dword ptr [esp + 8]
fdiv dword ptr ds:[unk_8cbbf0]
fcom dword ptr ds:[fOne]
fnstsw ax
test ah, 5
jp short loc_4f535c
fld st(0)
fld dword ptr ds:[fZero]
fcomp st(1)
fnstsw ax
fstp st(0)
test ah, 041h
jne short loc_4f535c
fstp st(0)
fld dword ptr ds:[fZero]
jmp short loc_4f5371
loc_4f535c:
fcom dword ptr ds:[fOne]
fnstsw ax
test ah, 5
jnp short loc_4f5371
fstp st(0)
fld dword ptr ds:[fOne]
loc_4f5371:
fld dword ptr ds:[unk_b6ba20]
mov al, byte ptr [esi + 0A9h]
cmp al, 2
fmul st(0), st(1)
fadd dword ptr ds:[unk_8cbbf8]
fstp dword ptr [esp + 8]
fstp st(0)
jne short loc_4f53a5
mov ecx, dword ptr [esp + 0Ch]
push offset unk_8cc0ec
push 5
push ecx
call near ptr _ZN15CAEAudioUtility18GetPiecewiseLinearEfsPA2_f
add esp, 0Ch
jmp short loc_4f53ab
loc_4f53a5:
fld dword ptr ds:[fOne]
loc_4f53ab:
mov edx, dword ptr [esi + 4]
test byte ptr [edx + 042Bh], 040h
je short loc_4f53c5
fld dword ptr ds:[unk_8cbc48]
fmul dword ptr [esp + 8]
fstp dword ptr [esp + 8]
loc_4f53c5:
fmul dword ptr [esp + 8]
pop esi
ret 8
db 090h,090h,090h
.text ends
end
