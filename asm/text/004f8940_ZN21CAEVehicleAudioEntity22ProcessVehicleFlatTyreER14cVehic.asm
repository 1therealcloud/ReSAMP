.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN15CAEAudioUtility10AudioLog10Ef:near
extern _ZNK14CDamageManager14GetWheelStatusEi:near
extern fOne:byte
extern fZero:byte
extern g_blendDist_:byte
extern sub_4f8650:near
extern unk_858c24:byte
extern unk_859ef8:byte
extern unk_85a310:byte
extern unk_8cbd18:byte
extern unk_8cbd1c:byte
public _ZN21CAEVehicleAudioEntity22ProcessVehicleFlatTyreER14cVehicleParams
public loc_4f896b
public loc_4f8980
public loc_4f89b2
public loc_4f89b9
public loc_4f89cc
public loc_4f89e8
public loc_4f89f0
public loc_4f8a1e
public loc_4f8a27
public loc_4f8a30
public loc_4f8a51
public loc_4f8a5d
public loc_4f8a87
public loc_4f8ad8
public loc_4f8ae8
.text segment byte public use32 'CODE'
_ZN21CAEVehicleAudioEntity22ProcessVehicleFlatTyreER14cVehicleParams:
sub esp, 8
push ebx
push ebp
mov ebp, ecx
movsx eax, byte ptr [ebp + 080h]
cmp eax, 9
push esi
push edi
mov dword ptr [esp + 010h], 0C2C80000h
db 077h,05Ch ; ja 0x4f89b9
db 0Fh,0B6h,080h ; movzx eax, byte ptr [eax + 0x4f8ae8]
dd offset loc_4f8ae8
db 0FFh,024h,085h ; jmp dword ptr [eax*4 + 0x4f8ad8]
dd offset loc_4f8ad8
loc_4f896b:
mov edi, dword ptr [esp + 01Ch]
mov ecx, dword ptr [edi + 010h]
cmp word ptr [ecx + 022h], 01C9h
jne short loc_4f89b9
xor bl, bl
db 08Dh,064h,024h,00h ; lea esp, [esp]
loc_4f8980:
mov ecx, dword ptr [edi + 010h]
movzx esi, bl
push esi
add ecx, 05A0h
call near ptr _ZNK14CDamageManager14GetWheelStatusEi
cmp eax, 1
jne short loc_4f89b2
mov edx, dword ptr [edi + 010h]
fld dword ptr [edx + esi*4 + 07F4h]
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 041h
je near ptr loc_4f8a5d
loc_4f89b2:
inc bl
cmp bl, 4
jb short loc_4f8980
loc_4f89b9:
mov dword ptr [esp + 010h], 0C2C80000h
mov dword ptr [esp + 014h], 03F800000h
or esi, 0FFFFFFFFh
loc_4f89cc:
mov eax, dword ptr [esp + 010h]
mov ecx, dword ptr [esp + 014h]
push eax
push ecx
push esi
mov ecx, ebp
call near ptr sub_4f8650
pop edi
pop esi
pop ebp
pop ebx
add esp, 8
ret 4
loc_4f89e8:
mov edi, dword ptr [esp + 01Ch]
xor bl, bl
mov edi, edi
loc_4f89f0:
mov ecx, dword ptr [edi + 010h]
movzx esi, bl
push esi
add ecx, 05A0h
call near ptr _ZNK14CDamageManager14GetWheelStatusEi
cmp eax, 1
jne short loc_4f8a1e
mov eax, dword ptr [edi + 010h]
fld dword ptr [eax + esi*4 + 07F4h]
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 041h
je short loc_4f8a5d
loc_4f8a1e:
inc bl
cmp bl, 4
jb short loc_4f89f0
jmp short loc_4f89b9
loc_4f8a27:
mov edi, dword ptr [esp + 01Ch]
mov edx, dword ptr [edi + 010h]
xor cl, cl
loc_4f8a30:
movzx eax, cl
cmp byte ptr [eax + edx*1 + 065Ch], 1
jne short loc_4f8a51
fld dword ptr [edx + eax*4 + 0730h]
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 041h
je short loc_4f8a5d
loc_4f8a51:
inc cl
cmp cl, 2
jb short loc_4f8a30
jmp near ptr loc_4f89b9
loc_4f8a5d:
fld dword ptr [edi + 01Ch]
mov ecx, dword ptr [edi + 014h]
fabs
fld dword ptr [ecx + 058h]
fmul dword ptr ds:[unk_858c24]
fdivp st(1), st(0)
fld dword ptr ds:[fOne]
fcomp st(1)
fnstsw ax
test ah, 5
jp short loc_4f8a87
fstp st(0)
fld dword ptr ds:[fOne]
loc_4f8a87:
fst dword ptr [esp + 01Ch]
mov esi, 4
fld dword ptr ds:[unk_8cbd18]
fmul st(0), st(1)
fadd qword ptr ds:[unk_85a310]
fstp dword ptr [esp + 014h]
fcomp qword ptr ds:[unk_859ef8]
fnstsw ax
test ah, 041h
jne near ptr loc_4f89cc
mov edx, dword ptr [esp + 01Ch]
push edx
call near ptr _ZN15CAEAudioUtility10AudioLog10Ef
fmul dword ptr ds:[g_blendDist_]
add esp, 4
fadd dword ptr ds:[unk_8cbd1c]
fstp dword ptr [esp + 010h]
jmp near ptr loc_4f89cc
db 08Dh,049h,00h ; lea ecx, [ecx]
loc_4f8ad8:
dd offset loc_4f89e8
dd offset loc_4f8a27
dd offset loc_4f896b
dd offset loc_4f89b9
loc_4f8ae8:
db 00h,01h,01h,03h,03h,03h,03h,03h,03h,02h,090h,090h,090h,090h,090h,090h
db 090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
