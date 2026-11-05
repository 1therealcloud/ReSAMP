.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN6CTimer22m_snTimeInMillisecondsE:byte
extern sub_65f330:near
extern sub_65f780:near
extern sub_65f930:near
public CTaskComplexTrackEntity__m28
public loc_66366d
public loc_663689
public loc_6636b9
public loc_6636c0
public loc_6636fb
public loc_663741
public loc_663777
public loc_663790
.text segment byte public use32 'CODE'
CTaskComplexTrackEntity__m28:
push esi
mov esi, ecx
mov eax, dword ptr [esi + 0Ch]
test eax, eax
push edi
je near ptr loc_663777
mov al, byte ptr [esi + 038h]
test al, al
je short loc_663689
test al, al
je short loc_663689
mov al, byte ptr [esi + 039h]
test al, al
je short loc_66366d
mov eax, dword ptr ds:[_ZN6CTimer22m_snTimeInMillisecondsE]
mov dword ptr [esi + 030h], eax
mov byte ptr [esi + 039h], 0
loc_66366d:
mov eax, dword ptr [esi + 030h]
mov ecx, dword ptr [esi + 034h]
mov edi, dword ptr ds:[_ZN6CTimer22m_snTimeInMillisecondsE]
add ecx, eax
cmp edi, ecx
sbb al, al
inc al
test al, al
jne near ptr loc_663777
loc_663689:
mov edi, dword ptr [esp + 0Ch]
push edi
mov ecx, esi
call near ptr sub_65f780
mov ecx, dword ptr [esi + 8]
mov edx, dword ptr [ecx]
call dword ptr [edx + 010h]
cmp eax, 038Ah
jne short loc_6636fb
fld dword ptr [esi + 028h]
fld st(0)
fmul st(0), st(1)
fld dword ptr [esi + 050h]
fcompp
fnstsw ax
fstp st(0)
test ah, 041h
jne short loc_6636c0
loc_6636b9:
xor eax, eax
pop edi
pop esi
ret 4
loc_6636c0:
fld dword ptr [esi + 024h]
fld st(0)
fmul st(0), st(1)
fld dword ptr [esi + 050h]
fcompp
fnstsw ax
fstp st(0)
test ah, 5
jp near ptr loc_663790
mov ecx, dword ptr [esi + 8]
mov eax, dword ptr [ecx]
push 0
push 1
push edi
call dword ptr [eax + 018h]
test al, al
je near ptr loc_663790
mov edx, dword ptr [esi]
push edi
mov ecx, esi
call dword ptr [edx + 020h]
pop edi
pop esi
ret 4
loc_6636fb:
mov ecx, dword ptr [esi + 8]
mov eax, dword ptr [ecx]
call dword ptr [eax + 010h]
cmp eax, 039Eh
jne near ptr loc_663790
fld dword ptr [esi + 024h]
fld st(0)
fmul st(0), st(1)
fld dword ptr [esi + 050h]
fcompp
fnstsw ax
fstp st(0)
test ah, 1
jne short loc_663741
mov ecx, dword ptr [esi + 8]
mov edx, dword ptr [ecx]
push 0
push 1
push edi
call dword ptr [edx + 018h]
test al, al
je short loc_663741
mov eax, dword ptr [esi]
push edi
mov ecx, esi
call dword ptr [eax + 020h]
pop edi
pop esi
ret 4
loc_663741:
push edi
mov ecx, esi
call near ptr sub_65f930
mov ecx, dword ptr [esi + 8]
lea edx, [esi + 044h]
mov edi, dword ptr [edx]
sub esp, 0Ch
mov eax, esp
mov dword ptr [eax], edi
mov edi, dword ptr [edx + 4]
mov edx, dword ptr [edx + 8]
mov dword ptr [eax + 4], edi
mov dword ptr [eax + 8], edx
call near ptr sub_65f330
fld dword ptr [esi + 03Ch]
fstp dword ptr [ecx + 020h]
mov eax, dword ptr [esi + 8]
pop edi
pop esi
ret 4
loc_663777:
mov ecx, dword ptr [esi + 8]
mov edx, dword ptr [esp + 0Ch]
mov eax, dword ptr [ecx]
push 0
push 1
push edx
call dword ptr [eax + 018h]
test al, al
jne near ptr loc_6636b9
loc_663790:
mov eax, dword ptr [esi + 8]
pop edi
pop esi
ret 4
db 090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
