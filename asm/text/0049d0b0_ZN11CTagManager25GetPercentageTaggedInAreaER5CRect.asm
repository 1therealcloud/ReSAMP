.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN11CTagManager10ms_numTagsE:byte
extern __ftol2:near
extern unk_858628:byte
extern unk_a9a8b8:byte
extern unk_a9a8c4:byte
public _ZN11CTagManager25GetPercentageTaggedInAreaER5CRect
public loc_49d0d0
public loc_49d0e4
public loc_49d0e7
public loc_49d12e
public loc_49d130
public loc_49d13d
.text segment byte public use32 'CODE'
_ZN11CTagManager25GetPercentageTaggedInAreaER5CRect:
sub esp, 0Ch
mov ecx, dword ptr ds:[_ZN11CTagManager10ms_numTagsE]
push ebp
push edi
xor edi, edi
xor ebp, ebp
test ecx, ecx
mov dword ptr [esp + 0Ch], edi
mov dword ptr [esp + 8], ebp
je short loc_49d13d
push esi
mov esi, dword ptr [esp + 01Ch]
loc_49d0d0:
mov eax, dword ptr [ecx*8 + unk_a9a8b8]
mov edx, dword ptr [eax + 014h]
dec ecx
test edx, edx
je short loc_49d0e4
lea eax, [edx + 030h]
jmp short loc_49d0e7
loc_49d0e4:
add eax, 4
loc_49d0e7:
fld dword ptr [eax]
mov eax, dword ptr [eax + 4]
fcom dword ptr [esi]
mov dword ptr [esp + 014h], eax
fnstsw ax
test ah, 5
jnp short loc_49d12e
fcomp dword ptr [esi + 8]
fnstsw ax
test ah, 041h
je short loc_49d130
fld dword ptr [esp + 014h]
fcomp dword ptr [esi + 0Ch]
fnstsw ax
test ah, 5
jnp short loc_49d130
fld dword ptr [esp + 014h]
fcomp dword ptr [esi + 4]
fnstsw ax
test ah, 041h
je short loc_49d130
mov al, byte ptr [ecx*8 + unk_a9a8c4]
inc edi
cmp al, 0E4h
jbe short loc_49d130
inc ebp
jmp short loc_49d130
loc_49d12e:
fstp st(0)
loc_49d130:
test ecx, ecx
jne short loc_49d0d0
mov dword ptr [esp + 0Ch], ebp
mov dword ptr [esp + 010h], edi
pop esi
loc_49d13d:
fild dword ptr [esp + 8]
pop edi
pop ebp
fidiv dword ptr [esp + 4]
fmul dword ptr ds:[unk_858628]
add esp, 0Ch
jmp near ptr __ftol2
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
