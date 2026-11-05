.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_86db2c:byte
public CTaskSimpleWaitForBus__m1C
public loc_632ab5
public loc_632b0c
public loc_632b1a
.text segment byte public use32 'CODE'
CTaskSimpleWaitForBus__m1C:
mov eax, dword ptr [esp + 4]
push ebp
push esi
push edi
mov edi, dword ptr [eax + 047Ch]
add edi, 0E0h
xor esi, esi
loc_632ab5:
mov edx, dword ptr [edi + esi*4]
test edx, edx
je short loc_632b0c
test byte ptr [edx + 0429h], 2
je short loc_632b0c
fld dword ptr [edx + 04Ch]
fld dword ptr [edx + 048h]
fld dword ptr [edx + 044h]
fld st(0)
fmul st(0), st(1)
fld st(2)
fmul st(0), st(3)
faddp st(1), st(0)
fld st(3)
fmul st(0), st(4)
faddp st(1), st(0)
fld dword ptr ds:[unk_86db2c]
fmul dword ptr ds:[unk_86db2c]
fcompp
fstp st(0)
fnstsw ax
fstp st(0)
test ah, 041h
fstp st(0)
jne short loc_632b0c
movzx eax, byte ptr [edx + 0488h]
movzx ebp, byte ptr [edx + 0484h]
dec eax
cmp ebp, eax
jl short loc_632b1a
loc_632b0c:
inc esi
cmp esi, 010h
jl short loc_632ab5
pop edi
pop esi
xor al, al
pop ebp
ret 4
loc_632b1a:
pop edi
pop esi
mov dword ptr [ecx + 8], edx
mov al, 1
pop ebp
ret 4
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
