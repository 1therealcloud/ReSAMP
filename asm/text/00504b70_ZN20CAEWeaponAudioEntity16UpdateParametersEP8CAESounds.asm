.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN14CAEAudioEntity20m_pAudioEventVolumesE:byte
extern _ZN5CGame8currAreaE:byte
extern _ZN6CTimer22m_snTimeInMillisecondsE:byte
extern _ZN8CAESound18StopSoundAndForgetEv:near
extern __ftol2:near
extern fOne:byte
extern fZero:byte
extern sub_504960:near
extern sub_504aa0:near
extern unk_858b10:byte
extern unk_858c58:byte
extern unk_858ca0:byte
extern unk_858ce8:byte
extern unk_858fa0:byte
extern unk_858fcc:byte
extern unk_859030:byte
extern unk_859ce4:byte
extern unk_862e1c:byte
public _ZN20CAEWeaponAudioEntity16UpdateParametersEP8CAESounds
public loc_504ba4
public loc_504bc3
public loc_504be6
public loc_504c2e
public loc_504c38
public loc_504c5f
public loc_504c83
public loc_504cb2
public loc_504cbc
public loc_504cd7
public loc_504cfb
public loc_504d16
public loc_504d31
public loc_504d5b
public loc_504d5d
public loc_504d6b
public loc_504d81
public loc_504d9b
public loc_504dc9
public loc_504e06
public loc_504e39
public loc_504e3e
public loc_504e40
public loc_504e66
public loc_504e8b
public loc_504eae
public loc_504ecd
public loc_504ef8
public loc_504f02
public loc_504f20
public loc_504f36
public loc_504f38
public loc_504f39
public loc_504f40
.text segment byte public use32 'CODE'
_ZN20CAEWeaponAudioEntity16UpdateParametersEP8CAESounds:
push ebx
push ebp
mov ebp, dword ptr ds:[_ZN6CTimer22m_snTimeInMillisecondsE]
push esi
mov esi, ecx
mov cx, word ptr [esp + 014h]
xor ebx, ebx
cmp cx, bx
db 0Fh,08Ch,077h,03h,00h,00h ; jl 0x504f02
push edi
mov edi, dword ptr [esp + 014h]
mov eax, dword ptr [edi + 0Ch]
dec eax
cmp eax, 0Dh
db 0Fh,087h,030h,03h,00h,00h ; ja 0x504ecd
db 0FFh,024h,085h ; jmp dword ptr [eax*4 + 0x504f40]
dd offset loc_504f40
loc_504ba4:
cmp dword ptr ds:[_ZN5CGame8currAreaE], ebx
je near ptr loc_504f38
fld dword ptr [edi + 014h]
fsub dword ptr ds:[fOne]
fstp dword ptr [edi + 014h]
pop edi
pop esi
pop ebp
pop ebx
ret 8
loc_504bc3:
mov eax, dword ptr [esi + 084h]
add eax, 012Ch
cmp eax, ebp
jae short loc_504be6
mov ecx, edi
call near ptr _ZN8CAESound18StopSoundAndForgetEv
pop edi
mov dword ptr [esi + 084h], ebx
pop esi
pop ebp
pop ebx
ret 8
loc_504be6:
mov ecx, dword ptr ds:[_ZN14CAEAudioEntity20m_pAudioEventVolumesE]
fld dword ptr [edi + 014h]
movsx edx, byte ptr [ecx + 091h]
mov dword ptr [esp + 018h], edx
fild dword ptr [esp + 018h]
fsub dword ptr ds:[unk_859030]
fstp dword ptr [esp + 018h]
fcom dword ptr [esp + 018h]
fnstsw ax
test ah, 5
jp near ptr loc_504f36
fadd dword ptr ds:[unk_858ca0]
fcom dword ptr [esp + 018h]
fnstsw ax
test ah, 5
jnp short loc_504c2e
fstp st(0)
fld dword ptr [esp + 018h]
loc_504c2e:
fstp dword ptr [edi + 014h]
pop edi
pop esi
pop ebp
pop ebx
ret 8
loc_504c38:
mov eax, dword ptr [esi + 088h]
add eax, 012Ch
cmp eax, ebp
jae near ptr loc_504f38
mov ecx, edi
call near ptr _ZN8CAESound18StopSoundAndForgetEv
pop edi
mov dword ptr [esi + 088h], ebx
pop esi
pop ebp
pop ebx
ret 8
loc_504c5f:
mov ecx, dword ptr [esi + 08Ch]
add ecx, 012Ch
cmp ecx, ebp
jae short loc_504c83
mov ecx, edi
call near ptr _ZN8CAESound18StopSoundAndForgetEv
pop edi
mov dword ptr [esi + 08Ch], ebx
pop esi
pop ebp
pop ebx
ret 8
loc_504c83:
fld dword ptr [edi + 01Ch]
fcom dword ptr ds:[unk_862e1c]
fnstsw ax
test ah, 5
jp near ptr loc_504f36
fadd dword ptr ds:[unk_858c58]
fcom dword ptr ds:[unk_862e1c]
fnstsw ax
test ah, 5
jnp short loc_504cb2
fstp st(0)
fld dword ptr ds:[unk_862e1c]
loc_504cb2:
fstp dword ptr [edi + 01Ch]
pop edi
pop esi
pop ebp
pop ebx
ret 8
loc_504cbc:
mov edx, dword ptr [esi + 090h]
add edx, 012Ch
cmp edx, ebp
jae short loc_504cd7
mov eax, dword ptr [edi + 8]
push eax
mov ecx, esi
call near ptr sub_504960
loc_504cd7:
mov al, byte ptr [esi + 07Fh]
db 03Ah,0C3h ; cmp al, bl
je near ptr loc_504f38
cmp al, 1
je near ptr loc_504f38
mov ecx, edi
call near ptr _ZN8CAESound18StopSoundAndForgetEv
pop edi
mov byte ptr [esi + 07Ch], bl
pop esi
pop ebp
pop ebx
ret 8
loc_504cfb:
mov ecx, dword ptr [esi + 090h]
add ecx, 012Ch
cmp ecx, ebp
jae short loc_504d16
mov edx, dword ptr [edi + 8]
push edx
mov ecx, esi
call near ptr sub_504960
loc_504d16:
cmp byte ptr [esi + 07Fh], 1
je near ptr loc_504f38
mov ecx, edi
call near ptr _ZN8CAESound18StopSoundAndForgetEv
pop edi
mov byte ptr [esi + 07Dh], bl
pop esi
pop ebp
pop ebx
ret 8
loc_504d31:
cmp byte ptr [esi + 07Fh], 1
je near ptr loc_504f38
fld dword ptr [edi + 014h]
fcom dword ptr ds:[unk_859ce4]
fnstsw ax
test ah, 041h
jne short loc_504d5b
fsub dword ptr ds:[unk_858ce8]
fstp dword ptr [edi + 014h]
pop edi
pop esi
pop ebp
pop ebx
ret 8
loc_504d5b:
fstp st(0)
loc_504d5d:
mov ecx, edi
call near ptr _ZN8CAESound18StopSoundAndForgetEv
pop edi
pop esi
pop ebp
pop ebx
ret 8
loc_504d6b:
mov eax, dword ptr [esi + 094h]
add eax, 012Ch
cmp eax, ebp
jae short loc_504d81
mov byte ptr [esi + 080h], 4
loc_504d81:
cmp byte ptr [esi + 080h], bl
je near ptr loc_504f38
mov ecx, edi
call near ptr _ZN8CAESound18StopSoundAndForgetEv
pop edi
pop esi
pop ebp
pop ebx
ret 8
loc_504d9b:
mov al, byte ptr [esi + 080h]
cmp al, 2
jne short loc_504e06
mov ecx, dword ptr [esi + 094h]
add ecx, 0190h
cmp ecx, ebp
jae short loc_504dc9
pop edi
mov dword ptr [esi + 094h], ebp
mov byte ptr [esi + 080h], 1
pop esi
pop ebp
pop ebx
ret 8
loc_504dc9:
fld dword ptr [edi + 01Ch]
fcom dword ptr ds:[unk_862e1c]
fnstsw ax
test ah, 041h
jne near ptr loc_504f36
fsub dword ptr ds:[unk_858fcc]
fcom dword ptr ds:[unk_862e1c]
fnstsw ax
test ah, 041h
je near ptr loc_504cb2
fstp st(0)
fld dword ptr ds:[unk_862e1c]
fstp dword ptr [edi + 01Ch]
pop edi
pop esi
pop ebp
pop ebx
ret 8
loc_504e06:
cmp al, 1
jne near ptr loc_504d5d
fld dword ptr [edi + 01Ch]
fcom dword ptr ds:[fOne]
fnstsw ax
test ah, 5
jp short loc_504e3e
fadd dword ptr ds:[unk_858b10]
fcom dword ptr ds:[fOne]
fnstsw ax
test ah, 5
jnp short loc_504e39
fstp st(0)
fld dword ptr ds:[fOne]
loc_504e39:
fstp dword ptr [edi + 01Ch]
jmp short loc_504e40
loc_504e3e:
fstp st(0)
loc_504e40:
mov edx, dword ptr [esi + 094h]
add edx, 012Ch
cmp edx, ebp
jae near ptr loc_504f38
mov eax, dword ptr [edi + 8]
push eax
mov ecx, esi
call near ptr sub_504aa0
pop edi
pop esi
pop ebp
pop ebx
ret 8
loc_504e66:
cmp byte ptr [esi + 080h], 3
jne near ptr loc_504f38
cmp cx, 03E8h
jle near ptr loc_504f38
pop edi
mov byte ptr [esi + 080h], bl
pop esi
pop ebp
pop ebx
ret 8
loc_504e8b:
fld dword ptr [edi + 010h]
call near ptr __ftol2
add eax, 0334h
cmp eax, ebp
jge near ptr loc_504f38
mov dword ptr [edi + 01Ch], 03F570A3Dh
pop edi
pop esi
pop ebp
pop ebx
ret 8
loc_504eae:
fld dword ptr [edi + 010h]
call near ptr __ftol2
add eax, 0898h
cmp eax, ebp
jge short loc_504f38
mov dword ptr [edi + 01Ch], 03F800000h
pop edi
pop esi
pop ebp
pop ebx
ret 8
loc_504ecd:
fld dword ptr [edi + 014h]
fcom dword ptr ds:[fZero]
fnstsw ax
test ah, 041h
jne short loc_504f36
fsub dword ptr ds:[unk_858fa0]
fcom dword ptr ds:[fZero]
fnstsw ax
test ah, 041h
je short loc_504ef8
fstp st(0)
fld dword ptr ds:[fZero]
loc_504ef8:
fstp dword ptr [edi + 014h]
pop edi
pop esi
pop ebp
pop ebx
ret 8
loc_504f02:
cmp cx, -1
jne short loc_504f39
mov eax, dword ptr [esp + 010h]
cmp eax, dword ptr [esi + 09Ch]
jne short loc_504f20
mov dword ptr [esi + 09Ch], ebx
pop esi
pop ebp
pop ebx
ret 8
loc_504f20:
cmp dword ptr [eax + 0Ch], 8
jne short loc_504f39
cmp byte ptr [esi + 07Fh], 2
jne short loc_504f39
mov byte ptr [esi + 07Fh], 3
pop esi
pop ebp
pop ebx
ret 8
loc_504f36:
fstp st(0)
loc_504f38:
pop edi
loc_504f39:
pop esi
pop ebp
pop ebx
ret 8
nop
loc_504f40:
dd offset loc_504ba4
dd offset loc_504bc3
dd offset loc_504c38
dd offset loc_504c5f
dd offset loc_504cbc
dd offset loc_504cfb
dd offset loc_504d31
dd offset loc_504ecd
dd offset loc_504d6b
dd offset loc_504d9b
dd offset loc_504ecd
dd offset loc_504e66
dd offset loc_504e8b
dd offset loc_504eae
nop
nop
nop
nop
nop
nop
nop
nop
.text ends
end
