.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN15CRealTimeShadow17SetShadowedObjectEP9CPhysical:near
extern _ZN6CWorld13PlayerInFocusE:byte
extern _ZN6CWorld7PlayersE:byte
extern unk_85b324:byte
public _ZN22CRealTimeShadowManager17GetRealTimeShadowEP9CPhysical
public loc_706996
public loc_7069ea
public loc_7069fc
public loc_706a04
public loc_706a0e
public loc_706a17
public loc_706a21
public loc_706a2b
public loc_706a35
public loc_706a3b
public loc_706a55
.text segment byte public use32 'CODE'
_ZN22CRealTimeShadowManager17GetRealTimeShadowEP9CPhysical:
push ebx
push ebp
mov ebp, dword ptr [esp + 0Ch]
mov al, byte ptr [ebp + 036h]
push esi
and al, 7
xor esi, esi
xor dl, dl
cmp al, 3
push edi
mov bl, 1
jne short loc_706996
mov edx, dword ptr [ebp + 0598h]
test edx, edx
sete dl
test dl, dl
jne short loc_7069ea
loc_706996:
movzx eax, byte ptr ds:[_ZN6CWorld13PlayerInFocusE]
imul eax, eax, 0190h
mov edi, dword ptr [eax + _ZN6CWorld7PlayersE]
test byte ptr [edi + 046Dh], 1
mov eax, dword ptr [edi + 058Ch]
je short loc_7069ea
test eax, eax
je short loc_7069ea
fld dword ptr [eax + 04Ch]
fld dword ptr [eax + 048h]
fld dword ptr [eax + 044h]
fld st(0)
fmul st(0), st(1)
fld st(2)
fmul st(0), st(3)
faddp st(1), st(0)
fld st(3)
fmul st(0), st(4)
faddp st(1), st(0)
fcomp dword ptr ds:[unk_85b324]
fstp st(0)
fnstsw ax
fstp st(0)
test ah, 041h
fstp st(0)
jne short loc_7069ea
xor bl, bl
loc_7069ea:
cmp byte ptr [ecx], 0
je short loc_706a55
test bl, bl
je short loc_706a55
test dl, dl
je short loc_7069fc
mov esi, dword ptr [ecx + 4]
jmp short loc_706a3b
loc_7069fc:
lea eax, [ecx + 0Ch]
mov edx, 3
loc_706a04:
mov ecx, dword ptr [eax - 4]
cmp dword ptr [ecx], 0
jne short loc_706a0e
mov esi, ecx
loc_706a0e:
mov ecx, dword ptr [eax]
cmp dword ptr [ecx], 0
jne short loc_706a17
mov esi, ecx
loc_706a17:
mov ecx, dword ptr [eax + 4]
cmp dword ptr [ecx], 0
jne short loc_706a21
mov esi, ecx
loc_706a21:
mov ecx, dword ptr [eax + 8]
cmp dword ptr [ecx], 0
jne short loc_706a2b
mov esi, ecx
loc_706a2b:
mov ecx, dword ptr [eax + 0Ch]
cmp dword ptr [ecx], 0
jne short loc_706a35
mov esi, ecx
loc_706a35:
add eax, 014h
dec edx
jne short loc_706a04
loc_706a3b:
test esi, esi
je short loc_706a55
push ebp
mov ecx, esi
call near ptr _ZN15CRealTimeShadow17SetShadowedObjectEP9CPhysical
mov dword ptr [ebp + 0134h], esi
mov byte ptr [esi + 4], 1
mov byte ptr [esi + 5], 0
loc_706a55:
pop edi
mov eax, esi
pop esi
pop ebp
pop ebx
ret 4
db 090h,090h
.text ends
end
