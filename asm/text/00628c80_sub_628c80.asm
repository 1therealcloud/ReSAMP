.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN11CWeaponInfo13GetWeaponInfoE11eWeaponTypea:near
extern _ZN4CPed14GetWeaponSkillEv:near
extern unk_858b8c:byte
extern unk_858c20:byte
extern unk_858c98:byte
extern unk_858f14:byte
public sub_628c80
public loc_628c96
public loc_628c99
public loc_628cc0
public loc_628cc3
public loc_628d7c
.text segment byte public use32 'CODE'
sub_628c80:
sub esp, 0Ch
push esi
mov esi, ecx
mov ecx, dword ptr [esp + 014h]
mov eax, dword ptr [ecx + 014h]
test eax, eax
je short loc_628c96
add eax, 030h
jmp short loc_628c99
loc_628c96:
lea eax, [ecx + 4]
loc_628c99:
push ebx
mov ebx, dword ptr [eax]
push ebp
push edi
lea edx, [esi + 014h]
mov edi, edx
mov dword ptr [edi], ebx
mov ebx, dword ptr [eax + 4]
mov dword ptr [edi + 4], ebx
mov eax, dword ptr [eax + 8]
mov dword ptr [edi + 8], eax
mov eax, dword ptr [esi + 010h]
mov edi, dword ptr [eax + 014h]
test edi, edi
je short loc_628cc0
add edi, 030h
jmp short loc_628cc3
loc_628cc0:
lea edi, [eax + 4]
loc_628cc3:
mov ebp, dword ptr [edi]
lea eax, [esi + 020h]
mov ebx, eax
mov dword ptr [ebx], ebp
mov ebp, dword ptr [edi + 4]
mov dword ptr [ebx + 4], ebp
mov edi, dword ptr [edi + 8]
mov dword ptr [ebx + 8], edi
fld dword ptr [eax]
fsub dword ptr [edx]
fstp dword ptr [esp + 010h]
mov edi, dword ptr [esp + 010h]
fld dword ptr [eax + 4]
fsub dword ptr [edx + 4]
fstp dword ptr [esp + 014h]
fld dword ptr [eax + 8]
lea eax, [esi + 02Ch]
fsub dword ptr [edx + 8]
mov edx, eax
mov dword ptr [edx], edi
mov edi, dword ptr [esp + 014h]
mov dword ptr [edx + 4], edi
fstp dword ptr [esp + 018h]
mov edi, dword ptr [esp + 018h]
mov dword ptr [edx + 8], edi
fld dword ptr [eax + 8]
fld dword ptr [eax + 4]
fld dword ptr [eax]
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
fstp dword ptr [esi + 048h]
movsx eax, byte ptr [ecx + 0718h]
imul eax, eax, 01Ch
mov edi, dword ptr [eax + ecx*1 + 05A0h]
call near ptr _ZN4CPed14GetWeaponSkillEv
push eax
push edi
call near ptr _ZN11CWeaponInfo13GetWeaponInfoE11eWeaponTypea
fld dword ptr [eax + 8]
fmul dword ptr ds:[unk_858b8c]
add esp, 8
pop edi
fst dword ptr [esi + 038h]
pop ebp
fmul dword ptr ds:[unk_858c20]
pop ebx
fld dword ptr ds:[unk_858c98]
fcomp st(1)
fnstsw ax
test ah, 041h
jne short loc_628d7c
fstp st(0)
fld dword ptr ds:[unk_858c98]
loc_628d7c:
fstp dword ptr [esi + 040h]
fld dword ptr [esi + 038h]
fmul dword ptr ds:[unk_858f14]
fstp dword ptr [esi + 038h]
pop esi
add esp, 0Ch
ret 4
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
