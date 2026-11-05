.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _Z11RwV3dLengthPK5RwV3d:near
extern _ZN19FxInterpInfoFloat_c6GetValEPff:near
extern unk_858cdc:byte
public _85A914__m8
public loc_4a64e4
public loc_4a64f0
public loc_4a6542
.text segment byte public use32 'CODE'
_85A914__m8:
mov al, byte ptr [ecx + 6]
sub esp, 040h
test al, al
je short loc_4a64e4
mov eax, dword ptr [esp + 048h]
mov dword ptr [esp + 048h], eax
jmp short loc_4a64f0
loc_4a64e4:
fld dword ptr [esp + 044h]
fdiv dword ptr [esp + 050h]
fstp dword ptr [esp + 048h]
loc_4a64f0:
mov edx, dword ptr [esp + 048h]
push esi
push edx
lea eax, [esp + 8]
push eax
add ecx, 8
call near ptr _ZN19FxInterpInfoFloat_c6GetValEPff
mov esi, dword ptr [esp + 05Ch]
mov ecx, dword ptr [esp + 4]
mov edx, dword ptr [esp + 8]
lea eax, [esi + 07Ch]
mov dword ptr [eax], ecx
mov ecx, dword ptr [esp + 0Ch]
push eax
mov byte ptr [esi + 079h], 1
mov dword ptr [esi + 080h], edx
mov dword ptr [esi + 084h], ecx
call near ptr _Z11RwV3dLengthPK5RwV3d
fcomp dword ptr ds:[unk_858cdc]
add esp, 4
fnstsw ax
test ah, 5
jp short loc_4a6542
mov byte ptr [esi + 07Ah], 1
loc_4a6542:
pop esi
add esp, 040h
ret 018h
db 090h,090h,090h,090h,090h,090h,090h
.text ends
end
