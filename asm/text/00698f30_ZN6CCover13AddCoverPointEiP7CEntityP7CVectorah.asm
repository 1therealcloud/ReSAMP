.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN6CCover11m_NumPointsE:byte
extern _ZN6CCover9m_aPointsE:byte
extern _ZN7CEntity17RegisterReferenceEPPS_:near
extern unk_858c98:byte
extern unk_858ca0:byte
extern unk_c197c9:byte
extern unk_c197ca:byte
extern unk_c197cc:byte
extern unk_c197d4:byte
extern unk_c197d8:byte
extern unk_c197dc:byte
extern unk_c197e0:byte
extern unk_c1a2c4:byte
public _ZN6CCover13AddCoverPointEiP7CEntityP7CVectorah
public loc_698f51
public loc_698f94
public loc_698f9d
public loc_698fb6
public loc_698fc6
public loc_698fc9
public loc_698fd2
public loc_698fdd
public loc_699068
public loc_699087
public loc_699092
public loc_6990ec
public loc_6990f4
public loc_699116
public loc_699118
public loc_69911b
.text segment byte public use32 'CODE'
_ZN6CCover13AddCoverPointEiP7CEntityP7CVectorah:
mov eax, dword ptr ds:[_ZN6CCover11m_NumPointsE]
sub esp, 014h
cmp eax, 064h
jge near ptr loc_69911b
push ebp
mov ebp, dword ptr [esp + 024h]
push esi
push edi
mov edi, dword ptr [esp + 028h]
mov edx, offset unk_c197d4
loc_698f51:
mov cl, byte ptr [edx - 0Ch]
mov esi, dword ptr [esp + 024h]
movsx eax, cl
cmp eax, esi
jne short loc_698f9d
dec eax
je short loc_698f94
dec eax
je short loc_698f94
dec eax
jne short loc_698f9d
fld dword ptr [ebp]
fcomp dword ptr [edx - 8]
fnstsw ax
test ah, 044h
jp short loc_698f9d
fld dword ptr [ebp + 4]
fcomp dword ptr [edx - 4]
fnstsw ax
test ah, 044h
jp short loc_698f9d
fld dword ptr [ebp + 8]
fcomp dword ptr [edx]
fnstsw ax
test ah, 044h
jnp near ptr loc_699118
jmp short loc_698f9d
loc_698f94:
cmp edi, dword ptr [edx + 4]
je near ptr loc_699118
loc_698f9d:
test cl, cl
je near ptr loc_699068
test ebp, ebp
je short loc_698fb6
mov eax, ebp
mov ecx, dword ptr [eax]
mov dword ptr [esp + 014h], ecx
mov ecx, dword ptr [eax + 4]
jmp short loc_698fd2
loc_698fb6:
test edi, edi
je short loc_698fdd
mov eax, dword ptr [edi + 014h]
test eax, eax
je short loc_698fc6
add eax, 030h
jmp short loc_698fc9
loc_698fc6:
lea eax, [edi + 4]
loc_698fc9:
mov ecx, dword ptr [eax]
mov dword ptr [esp + 014h], ecx
mov ecx, dword ptr [eax + 4]
loc_698fd2:
mov eax, dword ptr [eax + 8]
mov dword ptr [esp + 018h], ecx
mov dword ptr [esp + 01Ch], eax
loc_698fdd:
fld dword ptr [edx - 8]
fsub dword ptr [esp + 014h]
fld st(0)
fld dword ptr [edx - 4]
fsub dword ptr [esp + 018h]
fst dword ptr [esp + 0Ch]
fld dword ptr [edx]
fsub dword ptr [esp + 01Ch]
fst dword ptr [esp + 010h]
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
fcomp dword ptr ds:[unk_858c98]
fnstsw ax
test ah, 5
jnp near ptr loc_699116
fld dword ptr [esp + 0Ch]
fld dword ptr [esp + 010h]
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
fcomp dword ptr ds:[unk_858ca0]
fnstsw ax
test ah, 5
jp short loc_699068
mov al, byte ptr [edx - 0Ah]
sub al, byte ptr [esp + 034h]
cmp al, 020h
jb near ptr loc_699118
cmp al, 0DFh
ja near ptr loc_699118
loc_699068:
add edx, 01Ch
cmp edx, offset unk_c1a2c4
jl near ptr loc_698f51
mov al, byte ptr ds:[_ZN6CCover9m_aPointsE]
xor esi, esi
test al, al
je short loc_699092
mov eax, offset _ZN6CCover9m_aPointsE
loc_699087:
mov cl, byte ptr [eax + 01Ch]
add eax, 01Ch
inc esi
test cl, cl
jne short loc_699087
loc_699092:
mov cl, byte ptr [esp + 024h]
imul esi, esi, 01Ch
mov dl, byte ptr [esp + 034h]
mov al, byte ptr [esp + 030h]
mov byte ptr [esi + _ZN6CCover9m_aPointsE], cl
mov byte ptr [esi + unk_c197ca], dl
mov edx, dword ptr ds:[_ZN6CCover11m_NumPointsE]
mov byte ptr [esi + unk_c197c9], al
xor ecx, ecx
mov dword ptr [esi + unk_c197dc], ecx
inc edx
test edi, edi
lea eax, [esi + unk_c197d8]
mov dword ptr [esi + unk_c197e0], ecx
mov dword ptr ds:[_ZN6CCover11m_NumPointsE], edx
mov dword ptr [eax], edi
je short loc_6990f4
mov dl, byte ptr [edi + 036h]
and dl, 7
cmp dl, 1
jne short loc_6990ec
mov cl, byte ptr [edi + 02Eh]
test cl, cl
je short loc_6990f4
loc_6990ec:
push eax
mov ecx, edi
call near ptr _ZN7CEntity17RegisterReferenceEPPS_
loc_6990f4:
test ebp, ebp
je short loc_699118
mov ecx, dword ptr [ebp]
lea eax, [esi + unk_c197cc]
mov dword ptr [eax], ecx
mov edx, dword ptr [ebp + 4]
pop edi
mov dword ptr [eax + 4], edx
mov ecx, dword ptr [ebp + 8]
pop esi
mov dword ptr [eax + 8], ecx
pop ebp
add esp, 014h
ret
loc_699116:
fstp st(0)
loc_699118:
pop edi
pop esi
pop ebp
loc_69911b:
add esp, 014h
ret
db 090h
.text ends
end
