.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN10CModelInfo14AddWeaponModelEi:near
extern _ZN14CBaseModelInfo11SetColModelEP9CColModelb:near
extern _ZN14CBaseModelInfo16SetTexDictionaryEPKc:near
extern _ZN14CTempColModels17ms_colModelWeaponE:byte
extern _ZN7CKeyGen15GetUppercaseKeyEPKc:near
extern aDSSSDF:byte
extern sscanf:near
public _ZN11CFileLoader16LoadWeaponObjectEPKc
.text segment byte public use32 'CODE'
_ZN11CFileLoader16LoadWeaponObjectEPKc:
sub esp, 04Ch
push esi
lea eax, [esp + 8]
push eax
lea ecx, [esp + 010h]
push ecx
lea edx, [esp + 018h]
push edx
lea eax, [esp + 044h]
push eax
mov eax, dword ptr [esp + 064h]
lea ecx, [esp + 030h]
push ecx
lea edx, [esp + 018h]
push edx
push offset aDSSSDF
push eax
call near ptr sscanf
mov ecx, dword ptr [esp + 024h]
push ecx
call near ptr _ZN10CModelInfo14AddWeaponModelEi
lea edx, [esp + 044h]
push edx
mov esi, eax
call near ptr _ZN7CKeyGen15GetUppercaseKeyEPKc
add esp, 028h
lea ecx, [esp + 038h]
mov dword ptr [esi + 4], eax
mov eax, dword ptr [esp + 8]
push ecx
mov ecx, esi
mov dword ptr [esi + 018h], eax
call near ptr _ZN14CBaseModelInfo16SetTexDictionaryEPKc
mov edx, dword ptr [esi]
lea eax, [esp + 010h]
push eax
mov ecx, esi
call dword ptr [edx + 030h]
push 0
push offset _ZN14CTempColModels17ms_colModelWeaponE
mov ecx, esi
call near ptr _ZN14CBaseModelInfo11SetColModelEP9CColModelb
mov eax, dword ptr [esp + 4]
pop esi
add esp, 04Ch
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
