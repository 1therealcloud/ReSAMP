.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN4CPed16SetCurrentWeaponE11eWeaponType:near
extern _ZN4CPed17RemoveWeaponModelEi:near
public _ZN26CTaskComplexUseMobilePhone16RemovePhoneModelEP4CPed
public loc_63492a
.text segment byte public use32 'CODE'
_ZN26CTaskComplexUseMobilePhone16RemovePhoneModelEP4CPed:
push esi
mov esi, dword ptr [esp + 8]
push 014Ah
mov ecx, esi
call near ptr _ZN4CPed17RemoveWeaponModelEi
mov eax, dword ptr [esi + 070Ch]
push eax
mov ecx, esi
call near ptr _ZN4CPed16SetCurrentWeaponE11eWeaponType
mov dword ptr [esi + 070Ch], 037h
mov esi, dword ptr [esi + 0480h]
test esi, esi
je short loc_63492a
mov byte ptr [esi + 085h], 0
loc_63492a:
pop esi
ret 4
db 090h,090h
.text ends
end
