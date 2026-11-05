.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern sub_65b460:near
extern sub_65b820:near
public CTaskComplexFleePoint__m20
public loc_65d1a2
public loc_65d1b3
public loc_65d20a
public loc_65d219
public loc_65d231
.text segment byte public use32 'CODE'
CTaskComplexFleePoint__m20:
push esi
mov esi, ecx
mov ecx, dword ptr [esi + 8]
mov eax, dword ptr [ecx]
push edi
xor edi, edi
call dword ptr [eax + 010h]
mov ecx, dword ptr [esi + 8]
mov edx, dword ptr [ecx]
call dword ptr [edx + 010h]
cmp eax, 0384h
jg near ptr loc_65d219
je short loc_65d1b3
cmp eax, 0F4h
je short loc_65d1a2
cmp eax, 02CAh
jne near ptr loc_65d231
mov eax, dword ptr [esp + 0Ch]
push eax
mov ecx, esi
call near ptr sub_65b820
push 0384h
mov ecx, esi
call near ptr sub_65b460
pop edi
pop esi
ret 4
loc_65d1a2:
push 0516h
mov ecx, esi
call near ptr sub_65b460
pop edi
pop esi
ret 4
loc_65d1b3:
mov ecx, dword ptr [esp + 0Ch]
push ecx
mov ecx, esi
call near ptr sub_65b820
fld dword ptr [esi + 018h]
fsub dword ptr [esi + 0Ch]
mov ecx, esi
fld dword ptr [esi + 01Ch]
fsub dword ptr [esi + 010h]
fld dword ptr [esi + 020h]
fsub dword ptr [esi + 014h]
fld dword ptr [esi + 034h]
fld st(1)
fmul st(0), st(2)
fld st(3)
fmul st(0), st(4)
faddp st(1), st(0)
fld st(4)
fmul st(0), st(5)
faddp st(1), st(0)
fld st(1)
fmul st(0), st(2)
fcompp
fstp st(0)
fstp st(0)
fnstsw ax
fstp st(0)
test ah, 5
fstp st(0)
jp short loc_65d20a
push 0387h
call near ptr sub_65b460
pop edi
pop esi
ret 4
loc_65d20a:
push 0384h
call near ptr sub_65b460
pop edi
pop esi
ret 4
loc_65d219:
cmp eax, 0387h
jne short loc_65d231
push 0F4h
mov ecx, esi
call near ptr sub_65b460
pop edi
pop esi
ret 4
loc_65d231:
mov eax, edi
pop edi
pop esi
ret 4
db 090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
