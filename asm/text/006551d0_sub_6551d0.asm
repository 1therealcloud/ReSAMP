.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern sub_5f3660:near
extern sub_5f3ac0:near
extern sub_5f6110:near
extern unk_8d22b0:byte
public sub_6551d0
public loc_65521b
public loc_65521e
public loc_655244
public loc_655247
public loc_655260
public loc_655263
.text segment byte public use32 'CODE'
sub_6551d0:
sub esp, 044h
mov eax, dword ptr ds:[unk_8d22b0]
push esi
push edi
mov edi, dword ptr [esp + 050h]
mov esi, ecx
mov dword ptr ds:[unk_8d22b0], 03F333333h
mov ecx, dword ptr [esi + 020h]
push 0
push ecx
lea edx, [esi + 010h]
mov dword ptr [esp + 010h], eax
mov eax, dword ptr [esi + 01Ch]
push edx
push eax
push edi
call near ptr sub_5f6110
mov ecx, dword ptr [esp + 01Ch]
mov dword ptr ds:[unk_8d22b0], ecx
mov eax, dword ptr [edi + 014h]
add esp, 014h
test eax, eax
je short loc_65521b
add eax, 030h
jmp short loc_65521e
loc_65521b:
lea eax, [edi + 4]
loc_65521e:
mov eax, dword ptr [eax + 8]
lea edx, [esp + 0Ch]
push edx
mov edx, dword ptr [esi + 01Ch]
lea ecx, [esp + 020h]
push ecx
push edx
push eax
call near ptr sub_5f3660
mov eax, dword ptr [edi + 014h]
add esp, 010h
test eax, eax
je short loc_655244
add eax, 030h
jmp short loc_655247
loc_655244:
lea eax, [edi + 4]
loc_655247:
mov ecx, dword ptr [esi + 01Ch]
push ecx
push eax
call near ptr sub_5f3ac0
mov ecx, dword ptr [edi + 014h]
add esp, 8
test ecx, ecx
je short loc_655260
add ecx, 030h
jmp short loc_655263
loc_655260:
lea ecx, [edi + 4]
loc_655263:
lea edx, [eax + eax*2]
fld dword ptr [esp + edx*4 + 024h]
lea edx, [esp + edx*4 + 01Ch]
fmul dword ptr [ecx + 8]
pop edi
fld dword ptr [edx + 4]
pop esi
fmul dword ptr [ecx + 4]
faddp st(1), st(0)
fld dword ptr [edx]
fmul dword ptr [ecx]
faddp st(1), st(0)
fadd dword ptr [esp + eax*4 + 4]
add esp, 044h
ret 4
db 090h,090h,090h,090h,090h
.text ends
end
