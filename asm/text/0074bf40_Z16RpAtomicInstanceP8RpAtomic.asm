.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _RwResourcesFreeResEntry:near
public _Z16RpAtomicInstanceP8RpAtomic
public loc_74bf54
public loc_74bf6d
public loc_74bf90
.text segment byte public use32 'CODE'
_Z16RpAtomicInstanceP8RpAtomic:
push esi
push edi
mov edi, dword ptr [esp + 0Ch]
mov esi, dword ptr [edi + 018h]
cmp dword ptr [esi + 018h], 1
je short loc_74bf54
pop edi
xor eax, eax
pop esi
ret
loc_74bf54:
test dword ptr [esi + 8], 01000000h
jne short loc_74bf90
mov eax, dword ptr [esi + 058h]
test eax, eax
je short loc_74bf6d
push eax
call near ptr _RwResourcesFreeResEntry
add esp, 4
loc_74bf6d:
mov ecx, dword ptr [esi + 8]
push edi
or ecx, 02000000h
mov dword ptr [esi + 8], ecx
call dword ptr [edi + 048h]
mov eax, dword ptr [esi + 8]
add esp, 4
and eax, 0FDFFFFFFh
or eax, 01000000h
mov dword ptr [esi + 8], eax
loc_74bf90:
pop edi
mov eax, 1
pop esi
ret
db 090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
