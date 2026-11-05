.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN4CPed3SayEtjfhhh:near
extern _ZN6CTimer22m_snTimeInMillisecondsE:byte
extern fOne:byte
extern sub_46fe60:near
extern sub_696ee0:near
extern sub_696f90:near
extern unk_86fc84:byte
extern unk_86fc88:byte
public CTaskComplexInvestigateDeadPed__m28
public loc_697a23
public loc_697a52
public loc_697a75
public loc_697b17
public loc_697b41
.text segment byte public use32 'CODE'
CTaskComplexInvestigateDeadPed__m28:
sub esp, 018h
push esi
mov esi, ecx
mov eax, dword ptr [esi + 0Ch]
test eax, eax
jne short loc_697a23
mov eax, dword ptr [esp + 020h]
push eax
push 0516h
call near ptr sub_696f90
pop esi
add esp, 018h
ret 4
loc_697a23:
mov ecx, dword ptr [esi + 8]
mov edx, dword ptr [ecx]
push ebx
push edi
call dword ptr [edx + 010h]
cmp eax, 0387h
jne near ptr loc_697b17
mov al, byte ptr [esi + 018h]
test al, al
je short loc_697a75
mov al, byte ptr [esi + 019h]
test al, al
je short loc_697a52
mov eax, dword ptr ds:[_ZN6CTimer22m_snTimeInMillisecondsE]
mov dword ptr [esi + 010h], eax
mov byte ptr [esi + 019h], 0
loc_697a52:
mov ecx, dword ptr [esi + 014h]
mov ebx, dword ptr [esi + 010h]
mov edi, dword ptr ds:[_ZN6CTimer22m_snTimeInMillisecondsE]
add ecx, ebx
cmp edi, ecx
sbb al, al
inc al
test al, al
je short loc_697a75
pop edi
pop ebx
xor eax, eax
pop esi
add esp, 018h
ret 4
loc_697a75:
mov ebx, dword ptr [esi + 8]
lea edi, [esi + 01Ch]
mov edx, edi
mov eax, dword ptr [edx]
mov ecx, dword ptr [edx + 4]
mov edx, dword ptr [edx + 8]
mov dword ptr [esp + 018h], eax
mov dword ptr [esp + 01Ch], ecx
mov ecx, dword ptr [esp + 028h]
lea eax, [esp + 0Ch]
push eax
push ecx
mov ecx, esi
mov dword ptr [esp + 028h], edx
call near ptr sub_696ee0
fld dword ptr [esp + 0Ch]
fsub dword ptr [esp + 018h]
fld dword ptr [esp + 010h]
fsub dword ptr [esp + 01Ch]
fld dword ptr [esp + 014h]
fsub dword ptr [esp + 020h]
fld st(0)
fmul st(0), st(1)
fld st(2)
fmul st(0), st(3)
faddp st(1), st(0)
fld st(3)
fmul st(0), st(4)
faddp st(1), st(0)
fcomp dword ptr ds:[fOne]
fstp st(0)
fnstsw ax
fstp st(0)
test ah, 041h
fstp st(0)
jne short loc_697b41
mov eax, dword ptr [esp + 0Ch]
mov ecx, dword ptr [esp + 010h]
mov edx, edi
mov dword ptr [edx], eax
mov eax, dword ptr [esp + 014h]
mov dword ptr [edx + 4], ecx
mov dword ptr [edx + 8], eax
mov ecx, dword ptr ds:[unk_86fc88]
mov edx, dword ptr ds:[unk_86fc84]
push 0
push ecx
push edx
push edi
mov ecx, ebx
call near ptr sub_46fe60
mov eax, dword ptr [esi + 8]
pop edi
pop ebx
pop esi
add esp, 018h
ret 4
loc_697b17:
mov ecx, dword ptr [esi + 8]
mov eax, dword ptr [ecx]
call dword ptr [eax + 010h]
cmp eax, 0190h
jne short loc_697b41
mov ecx, dword ptr [esp + 028h]
push 0
push 0
push 0
push 03F800000h
push 0
push 0B5h
call near ptr _ZN4CPed3SayEtjfhhh
loc_697b41:
mov eax, dword ptr [esi + 8]
pop edi
pop ebx
pop esi
add esp, 018h
ret 4
db 090h,090h,090h
.text ends
end
