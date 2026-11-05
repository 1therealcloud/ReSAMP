.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern sub_41ce30:near
public sub_41d350
public loc_41d391
public loc_41d39e
public loc_41d3be
public loc_41d3c3
.text segment byte public use32 'CODE'
sub_41d350:
push ebx
push esi
mov esi, dword ptr [esp + 0Ch]
push edi
mov edi, dword ptr [esp + 014h]
push 1
push 0
push edi
push esi
call near ptr sub_41ce30
fstp st(0)
mov dl, byte ptr [esi + 042Ch]
mov eax, dword ptr [esi + 014h]
or dl, 4
add esp, 010h
test eax, eax
mov byte ptr [esi + 042Ch], dl
mov byte ptr [esi + 03D0h], 0Ah
lea ebx, [eax + 030h]
jne short loc_41d3be
lea ebx, [esi + 4]
lea edx, [esi + 4]
loc_41d391:
test eax, eax
lea ecx, [eax + 030h]
jne short loc_41d3c3
lea ecx, [esi + 4]
lea eax, [esi + 4]
loc_41d39e:
fld dword ptr [eax + 4]
fsub dword ptr [edi + 4]
fld dword ptr [ecx + 4]
fsub dword ptr [edi + 4]
fmulp st(1), st(0)
fld dword ptr [edx]
fsub dword ptr [edi]
fld dword ptr [ebx]
fsub dword ptr [edi]
pop edi
pop esi
fmulp st(1), st(0)
pop ebx
faddp st(1), st(0)
fsqrt
ret
loc_41d3be:
lea edx, [eax + 030h]
jmp short loc_41d391
loc_41d3c3:
add eax, 030h
jmp short loc_41d39e
db 090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
