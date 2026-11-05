.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_8d26d0:byte
extern unk_8d2bd0:byte
public sub_617490
public loc_6174a1
public loc_6174b6
.text segment byte public use32 'CODE'
sub_617490:
sub esp, 028h
push esi
mov edx, ecx
mov esi, dword ptr [edx + 8]
push edi
xor ecx, ecx
mov eax, offset unk_8d26d0
loc_6174a1:
movsx edi, word ptr [eax]
cmp esi, edi
je short loc_6174b6
add eax, 028h
inc ecx
cmp eax, offset unk_8d2bd0
jl short loc_6174a1
or ecx, 0FFFFFFFFh
loc_6174b6:
lea esi, [ecx + ecx*4]
lea esi, [esi*8 + unk_8d26d0]
mov ecx, 0Ah
lea edi, [esp + 8]
rep movsd
fld dword ptr [esp + 0Ch]
fsub dword ptr [esp + 018h]
fstp dword ptr [edx + 07Ch]
fld dword ptr [esp + 010h]
fsub dword ptr [esp + 020h]
fstp dword ptr [edx + 080h]
fld dword ptr [esp + 014h]
fsub dword ptr [esp + 028h]
pop edi
pop esi
fstp dword ptr [edx + 084h]
fld dword ptr [esp + 014h]
fadd dword ptr [esp + 4]
fstp dword ptr [edx + 088h]
fld dword ptr [esp + 01Ch]
fadd dword ptr [esp + 8]
fstp dword ptr [edx + 08Ch]
fld dword ptr [esp + 024h]
fadd dword ptr [esp + 0Ch]
fstp dword ptr [edx + 090h]
add esp, 028h
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
