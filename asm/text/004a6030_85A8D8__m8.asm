.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN16FxInterpInfo32_c6GetValEPff:near
public _85A8D8__m8
public loc_4a6047
public loc_4a6053
public loc_4a6092
.text segment byte public use32 'CODE'
_85A8D8__m8:
sub esp, 040h
push esi
mov esi, ecx
mov al, byte ptr [esi + 6]
test al, al
je short loc_4a6047
mov eax, dword ptr [esp + 04Ch]
mov dword ptr [esp + 04Ch], eax
jmp short loc_4a6053
loc_4a6047:
fld dword ptr [esp + 048h]
fdiv dword ptr [esp + 054h]
fstp dword ptr [esp + 04Ch]
loc_4a6053:
mov ecx, dword ptr [esp + 04Ch]
push ecx
lea edx, [esp + 8]
push edx
lea ecx, [esi + 8]
call near ptr _ZN16FxInterpInfo32_c6GetValEPff
fld dword ptr [esp + 4]
mov eax, dword ptr [esp + 05Ch]
mov ecx, dword ptr [esp + 8]
fstp dword ptr [eax + 0Ch]
mov dword ptr [eax + 010h], ecx
cmp byte ptr [esi + 0Eh], 4
pop esi
jne short loc_4a6092
mov edx, dword ptr [esp + 8]
mov ecx, dword ptr [esp + 0Ch]
mov dword ptr [eax + 014h], edx
mov dword ptr [eax + 018h], ecx
add esp, 040h
ret 018h
loc_4a6092:
mov dword ptr [eax + 014h], 0
mov dword ptr [eax + 018h], 0
add esp, 040h
ret 018h
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
