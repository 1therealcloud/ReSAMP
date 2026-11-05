.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _Z13FindPlayerPedi:near
extern _ZN6CTimer22m_snTimeInMillisecondsE:byte
extern _ZN6CWorld13PlayerInFocusE:byte
extern fZero:byte
extern unk_b7ce80:byte
public sub_4ad550
public loc_4ad5a7
public loc_4ad5dc
public loc_4ad5ff
.text segment byte public use32 'CODE'
sub_4ad550:
push esi
push edi
mov edi, dword ptr [esp + 0Ch]
fld dword ptr [edi + 0548h]
mov esi, ecx
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 044h
jnp near ptr loc_4ad5ff
mov eax, dword ptr [esi + 0Ch]
cmp eax, 035h
je near ptr loc_4ad5ff
cmp eax, 036h
je short loc_4ad5ff
push -1
call near ptr _Z13FindPlayerPedi
add esp, 4
cmp eax, edi
jne short loc_4ad5a7
movzx eax, byte ptr ds:[_ZN6CWorld13PlayerInFocusE]
mov ecx, dword ptr ds:[_ZN6CTimer22m_snTimeInMillisecondsE]
imul eax, eax, 0190h
mov dword ptr [eax + unk_b7ce80], ecx
loc_4ad5a7:
fld dword ptr [esi + 4]
fcomp dword ptr [edi + 0548h]
fnstsw ax
test ah, 041h
jp short loc_4ad5dc
mov edx, dword ptr [esi + 4]
mov eax, dword ptr [esp + 010h]
mov dword ptr [eax + 4], edx
fld dword ptr [edi + 0548h]
fsub dword ptr [esi + 4]
fstp dword ptr [edi + 0548h]
pop edi
mov dword ptr [esi + 4], 0
pop esi
ret 8
loc_4ad5dc:
fld dword ptr [esi + 4]
mov edx, dword ptr [esp + 010h]
fsub dword ptr [edi + 0548h]
fstp dword ptr [esi + 4]
mov ecx, dword ptr [edi + 0548h]
mov dword ptr [edx + 4], ecx
mov dword ptr [edi + 0548h], 0
loc_4ad5ff:
pop edi
pop esi
ret 8
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
