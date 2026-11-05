.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN11CWeaponInfo14LoadWeaponDataEv:near
extern relatedToWeapon:byte
extern unk_c8a8ac:byte
extern unk_c8aabc:byte
extern unk_c8cdbc:byte
public _ZN11CWeaponInfo10InitialiseEv
public loc_5bf785
public loc_5bf807
.text segment byte public use32 'CODE'
_ZN11CWeaponInfo10InitialiseEv:
sub esp, 0Ch
push ebx
push ebp
push esi
push edi
mov dword ptr [esp + 010h], 0
mov edi, dword ptr [esp + 010h]
mov dword ptr [esp + 014h], 0
mov esi, dword ptr [esp + 014h]
mov dword ptr [esp + 018h], 0
mov ebp, dword ptr [esp + 018h]
xor ecx, ecx
mov eax, offset unk_c8aabc
or edx, 0FFFFFFFFh
loc_5bf785:
lea ebx, [eax + 020h]
mov dword ptr [ebx], edi
mov dword ptr [ebx + 4], esi
mov dword ptr [ebx + 8], ebp
mov ebx, 1
mov dword ptr [eax - 4], ecx
mov dword ptr [eax], ecx
mov dword ptr [eax + 4], ecx
mov dword ptr [eax + 8], edx
mov dword ptr [eax + 0Ch], edx
mov dword ptr [eax + 010h], edx
mov dword ptr [eax + 018h], ecx
mov word ptr [eax + 01Ch], cx
mov word ptr [eax + 01Eh], cx
mov dword ptr [eax + 02Ch], ebx
mov dword ptr [eax + 030h], ecx
mov dword ptr [eax + 034h], 03F800000h
mov dword ptr [eax + 038h], 03F800000h
mov dword ptr [eax + 03Ch], ecx
mov dword ptr [eax + 040h], ecx
mov dword ptr [eax + 044h], ecx
mov dword ptr [eax + 048h], ecx
mov dword ptr [eax + 04Ch], ecx
mov dword ptr [eax + 050h], ecx
mov dword ptr [eax + 054h], ecx
mov dword ptr [eax + 058h], ecx
mov dword ptr [eax + 05Ch], ecx
mov dword ptr [eax + 060h], ecx
mov dword ptr [eax + 064h], ecx
mov word ptr [eax + 068h], cx
mov dword ptr [eax + 014h], ecx
mov byte ptr [eax + 06Ah], 4
mov byte ptr [eax + 06Bh], bl
add eax, 070h
cmp eax, offset unk_c8cdbc
jl short loc_5bf785
pop edi
pop esi
pop ebp
mov eax, offset unk_c8a8ac
pop ebx
loc_5bf807:
mov dword ptr [eax - 4], ecx
mov dword ptr [eax], ecx
mov dword ptr [eax + 4], ecx
mov dword ptr [eax + 8], ecx
mov word ptr [eax + 0Ch], cx
mov word ptr [eax + 0Eh], cx
mov word ptr [eax + 010h], cx
mov word ptr [eax + 012h], cx
add eax, 018h
cmp eax, offset relatedToWeapon
jl short loc_5bf807
add esp, 0Ch
jmp near ptr _ZN11CWeaponInfo14LoadWeaponDataEv
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
