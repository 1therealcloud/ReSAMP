.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN12CPointLights7aLightsE:byte
extern _ZN12CPointLights9NumLightsE:byte
extern fOne:byte
extern unk_858b48:byte
extern unk_858b90:byte
extern unk_858f34:byte
extern unk_b6f02c:byte
extern unk_b6f03c:byte
extern unk_c3f0ec:byte
extern unk_c3f0f8:byte
extern unk_c3f0fc:byte
extern unk_c3f100:byte
extern unk_c3f104:byte
extern unk_c3f108:byte
extern unk_c3f10c:byte
extern unk_c3f10d:byte
extern unk_c3f10e:byte
public _ZN12CPointLights8AddLightEh7CVectorS0_ffffhbP7CEntity
public loc_7000f5
public loc_700149
public loc_700190
public loc_700197
public loc_70027c
public loc_7002bf
.text segment byte public use32 'CODE'
_ZN12CPointLights8AddLightEh7CVectorS0_ffffhbP7CEntity:
mov ecx, dword ptr ds:[unk_b6f03c]
sub esp, 010h
test ecx, ecx
lea eax, [ecx + 030h]
jne short loc_7000f5
mov eax, offset unk_b6f02c
loc_7000f5:
fld dword ptr [esp + 018h]
fsub dword ptr [eax]
fstp dword ptr [esp + 8]
fld dword ptr [esp + 030h]
fadd dword ptr ds:[unk_858b48]
db 0D9h,05Ch,024h,00h ; fstp dword ptr [esp]
fld dword ptr [esp + 8]
db 0D8h,05Ch,024h,00h ; fcomp dword ptr [esp]
fnstsw ax
test ah, 5
jp near ptr loc_7002bf
db 0D9h,044h,024h,00h ; fld dword ptr [esp]
fchs
fstp dword ptr [esp + 0Ch]
fld dword ptr [esp + 8]
fcomp dword ptr [esp + 0Ch]
fnstsw ax
test ah, 041h
jne near ptr loc_7002bf
test ecx, ecx
lea eax, [ecx + 030h]
jne short loc_700149
mov eax, offset unk_b6f02c
loc_700149:
fld dword ptr [esp + 01Ch]
fsub dword ptr [eax + 4]
fst dword ptr [esp + 4]
db 0D8h,05Ch,024h,00h ; fcomp dword ptr [esp]
fnstsw ax
test ah, 5
jp near ptr loc_7002bf
fld dword ptr [esp + 4]
fcomp dword ptr [esp + 0Ch]
fnstsw ax
test ah, 041h
jne near ptr loc_7002bf
mov edx, dword ptr ds:[_ZN12CPointLights9NumLightsE]
cmp edx, 020h
jge near ptr loc_7002bf
test ecx, ecx
je short loc_700190
lea eax, [ecx + 030h]
mov ecx, eax
jmp short loc_700197
loc_700190:
mov eax, offset unk_b6f02c
mov ecx, eax
loc_700197:
fld dword ptr [esp + 020h]
fsub dword ptr [ecx + 8]
fld dword ptr [esp + 020h]
fsub dword ptr [eax + 8]
fmulp st(1), st(0)
fld dword ptr [esp + 4]
fmul dword ptr [esp + 4]
faddp st(1), st(0)
fld dword ptr [esp + 8]
fmul dword ptr [esp + 8]
faddp st(1), st(0)
fsqrt
fst dword ptr [esp + 8]
db 0D8h,05Ch,024h,00h ; fcomp dword ptr [esp]
fnstsw ax
test ah, 5
jp near ptr loc_7002bf
mov al, byte ptr [esp + 014h]
db 0D9h,044h,024h,00h ; fld dword ptr [esp]
fmul dword ptr ds:[unk_858f34]
lea ecx, [edx + edx*2]
shl ecx, 4
mov byte ptr [ecx + unk_c3f10c], al
mov al, byte ptr [esp + 040h]
fcomp dword ptr [esp + 8]
mov byte ptr [ecx + unk_c3f10d], al
push esi
mov esi, dword ptr [esp + 01Ch]
lea eax, [ecx + _ZN12CPointLights7aLightsE]
mov dword ptr [eax], esi
mov esi, dword ptr [esp + 020h]
mov dword ptr [eax + 4], esi
mov esi, dword ptr [esp + 024h]
mov dword ptr [eax + 8], esi
mov esi, dword ptr [esp + 028h]
lea eax, [ecx + unk_c3f0ec]
mov dword ptr [eax], esi
mov esi, dword ptr [esp + 02Ch]
mov dword ptr [eax + 4], esi
mov esi, dword ptr [esp + 030h]
mov dword ptr [eax + 8], esi
mov eax, dword ptr [esp + 034h]
mov dword ptr [ecx + unk_c3f0f8], eax
mov al, byte ptr [esp + 048h]
mov byte ptr [ecx + unk_c3f10e], al
mov eax, dword ptr [esp + 04Ch]
mov dword ptr [ecx + unk_c3f108], eax
fnstsw ax
pop esi
test ah, 041h
jne short loc_70027c
mov eax, dword ptr [esp + 034h]
mov dword ptr [ecx + unk_c3f0fc], eax
mov eax, dword ptr [esp + 038h]
mov dword ptr [ecx + unk_c3f100], eax
mov eax, dword ptr [esp + 03Ch]
inc edx
mov dword ptr [ecx + unk_c3f104], eax
mov dword ptr ds:[_ZN12CPointLights9NumLightsE], edx
add esp, 010h
ret
loc_70027c:
fld dword ptr [esp + 8]
inc edx
db 0D8h,074h,024h,00h ; fdiv dword ptr [esp]
mov dword ptr ds:[_ZN12CPointLights9NumLightsE], edx
fsub dword ptr ds:[unk_858f34]
fmul dword ptr ds:[unk_858b90]
fsubr dword ptr ds:[fOne]
fld dword ptr [esp + 034h]
fmul st(0), st(1)
fstp dword ptr [ecx + unk_c3f0fc]
fld dword ptr [esp + 038h]
fmul st(0), st(1)
fstp dword ptr [ecx + unk_c3f100]
fmul dword ptr [esp + 03Ch]
fstp dword ptr [ecx + unk_c3f104]
loc_7002bf:
add esp, 010h
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
