.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN14CWindModifiers6NumberE:byte
extern unk_858a48:byte
extern unk_b6f02c:byte
extern unk_b6f03c:byte
extern unk_c81458:byte
extern unk_c81464:byte
extern unk_c81468:byte
public sub_72c8b0
public loc_72c8cd
public loc_72c8d2
public loc_72c948
.text segment byte public use32 'CODE'
sub_72c8b0:
mov ecx, dword ptr ds:[_ZN14CWindModifiers6NumberE]
cmp ecx, 010h
jge near ptr loc_72c948
mov eax, dword ptr ds:[unk_b6f03c]
test eax, eax
je short loc_72c8cd
add eax, 030h
jmp short loc_72c8d2
loc_72c8cd:
mov eax, offset unk_b6f02c
loc_72c8d2:
fld dword ptr [esp + 4]
fsub dword ptr [eax]
fld dword ptr [esp + 8]
fsub dword ptr [eax + 4]
fld dword ptr [esp + 0Ch]
fsub dword ptr [eax + 8]
fld st(0)
fmul st(0), st(1)
fld st(2)
fmul st(0), st(3)
faddp st(1), st(0)
fld st(3)
fmul st(0), st(4)
faddp st(1), st(0)
fsqrt
fstp st(3)
fstp st(0)
fstp st(0)
fcomp dword ptr ds:[unk_858a48]
fnstsw ax
test ah, 5
jp short loc_72c948
lea eax, [ecx + ecx*4]
shl eax, 2
push esi
mov esi, dword ptr [esp + 8]
lea edx, [eax + unk_c81458]
mov dword ptr [edx], esi
mov esi, dword ptr [esp + 0Ch]
mov dword ptr [edx + 4], esi
mov esi, dword ptr [esp + 010h]
mov dword ptr [edx + 8], esi
mov edx, dword ptr [esp + 014h]
mov dword ptr [eax + unk_c81464], edx
mov edx, dword ptr [esp + 018h]
inc ecx
mov dword ptr [eax + unk_c81468], edx
mov dword ptr ds:[_ZN14CWindModifiers6NumberE], ecx
pop esi
loc_72c948:
ret
db 090h,090h,090h,090h,090h,090h,090h
.text ends
end
