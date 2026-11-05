.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN11CTagManager10ms_numTagsE:byte
extern _ZN11CTagManager12ms_numTaggedE:byte
extern _ZN18CVisibilityPlugins12SetUserValueEP8RpAtomict:near
extern unk_a9a8b8:byte
extern unk_a9a8bc:byte
extern unk_a9a8c4:byte
public _ZN11CTagManager14SetAlphaInAreaER5CRecth
public loc_49d000
public loc_49d014
public loc_49d017
public loc_49d064
public loc_49d06d
public loc_49d06f
public loc_49d074
public loc_49d090
public loc_49d09d
public loc_49d0a7
.text segment byte public use32 'CODE'
_ZN11CTagManager14SetAlphaInAreaER5CRecth:
sub esp, 8
push ebx
push esi
mov esi, dword ptr ds:[_ZN11CTagManager10ms_numTagsE]
test esi, esi
je near ptr loc_49d074
mov bl, byte ptr [esp + 018h]
push edi
mov edi, dword ptr [esp + 018h]
db 08Dh,064h,024h,00h ; lea esp, [esp]
loc_49d000:
mov ecx, dword ptr [esi*8 + unk_a9a8b8]
mov eax, dword ptr [ecx + 014h]
dec esi
test eax, eax
je short loc_49d014
add eax, 030h
jmp short loc_49d017
loc_49d014:
lea eax, [ecx + 4]
loc_49d017:
fld dword ptr [eax]
mov eax, dword ptr [eax + 4]
fcom dword ptr [edi]
mov dword ptr [esp + 010h], eax
fnstsw ax
test ah, 5
jnp short loc_49d06d
fcomp dword ptr [edi + 8]
fnstsw ax
test ah, 041h
je short loc_49d06f
fld dword ptr [esp + 010h]
fcomp dword ptr [edi + 0Ch]
fnstsw ax
test ah, 5
jnp short loc_49d06f
fld dword ptr [esp + 010h]
fcomp dword ptr [edi + 4]
fnstsw ax
test ah, 041h
je short loc_49d06f
mov ecx, dword ptr [ecx + 018h]
test ecx, ecx
je short loc_49d064
movzx dx, bl
push edx
push ecx
call near ptr _ZN18CVisibilityPlugins12SetUserValueEP8RpAtomict
add esp, 8
loc_49d064:
mov byte ptr [esi*8 + unk_a9a8c4], bl
jmp short loc_49d06f
loc_49d06d:
fstp st(0)
loc_49d06f:
test esi, esi
jne short loc_49d000
pop edi
loc_49d074:
mov eax, dword ptr ds:[_ZN11CTagManager10ms_numTagsE]
xor ecx, ecx
test eax, eax
mov dword ptr ds:[_ZN11CTagManager12ms_numTaggedE], ecx
je short loc_49d0a7
mov dl, 0E4h
jmp short loc_49d090
db 08Dh,0A4h,024h,00h,00h,00h,00h ; lea esp, [esp]
loc_49d090:
mov bl, byte ptr [eax*8 + unk_a9a8bc]
dec eax
db 03Ah,0DAh ; cmp bl, dl
jbe short loc_49d09d
inc ecx
loc_49d09d:
test eax, eax
jne short loc_49d090
mov dword ptr ds:[_ZN11CTagManager12ms_numTaggedE], ecx
loc_49d0a7:
pop esi
pop ebx
add esp, 8
ret
db 090h,090h,090h
.text ends
end
