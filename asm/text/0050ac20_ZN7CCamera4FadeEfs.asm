.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN6CTimer22m_snTimeInMillisecondsE:byte
extern fZero:byte
extern unk_858b1c:byte
extern unk_858c24:byte
public _ZN7CCamera4FadeEfs
public loc_50ac5e
public loc_50ac83
public loc_50ac89
public loc_50acab
public loc_50acb1
public loc_50ace3
public loc_50acf7
public loc_50ad0e
.text segment byte public use32 'CODE'
_ZN7CCamera4FadeEfs:
mov dx, word ptr [esp + 8]
push ebx
mov bl, byte ptr [ecx + 025h]
push esi
mov esi, dword ptr [esp + 0Ch]
mov eax, 1
mov dword ptr [ecx + 0C04h], esi
mov byte ptr [ecx + 051h], al
mov word ptr [ecx + 0C30h], dx
mov esi, dword ptr ds:[_ZN6CTimer22m_snTimeInMillisecondsE]
mov dword ptr [ecx + 0C40h], esi
pop esi
test bl, bl
pop ebx
je short loc_50ac5e
cmp dx, ax
jne near ptr loc_50ad0e
loc_50ac5e:
fld dword ptr [esp + 4]
mov byte ptr [ecx + 052h], al
fmul dword ptr ds:[unk_858c24]
mov word ptr [ecx + 0C3Ah], dx
fcom dword ptr ds:[unk_858c24]
fnstsw ax
test ah, 041h
jne short loc_50ac83
fld st(0)
jmp short loc_50ac89
loc_50ac83:
fld dword ptr ds:[unk_858c24]
loc_50ac89:
fcomp dword ptr [esp + 4]
fnstsw ax
test ah, 5
jp short loc_50acab
fcom dword ptr ds:[unk_858c24]
fnstsw ax
test ah, 041h
je short loc_50acb1
fstp st(0)
fld dword ptr ds:[unk_858c24]
jmp short loc_50acb1
loc_50acab:
fstp st(0)
fld dword ptr [esp + 4]
loc_50acb1:
test dx, dx
fst dword ptr [ecx + 0C08h]
jne short loc_50acf7
fld dword ptr [esp + 4]
fsub st(0), st(1)
fstp dword ptr [ecx + 0C0Ch]
fsub dword ptr ds:[unk_858b1c]
fcom dword ptr ds:[fZero]
fnstsw ax
test ah, 041h
je short loc_50ace3
fstp st(0)
fld dword ptr ds:[fZero]
loc_50ace3:
fstp dword ptr [ecx + 0C08h]
mov eax, dword ptr ds:[_ZN6CTimer22m_snTimeInMillisecondsE]
mov dword ptr [ecx + 0C44h], eax
ret 8
loc_50acf7:
mov dword ptr [ecx + 0C0Ch], 0
fstp st(0)
mov eax, dword ptr ds:[_ZN6CTimer22m_snTimeInMillisecondsE]
mov dword ptr [ecx + 0C44h], eax
loc_50ad0e:
ret 8
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
