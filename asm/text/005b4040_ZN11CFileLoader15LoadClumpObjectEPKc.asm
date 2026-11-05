.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN10CModelInfo13AddClumpModelEi:near
extern _ZN14CBaseModelInfo11SetColModelEP9CColModelb:near
extern _ZN14CBaseModelInfo16SetTexDictionaryEPKc:near
extern _ZN14CTempColModels15ms_colModelBBoxE:byte
extern _ZN7CKeyGen15GetUppercaseKeyEPKc:near
extern aDSS:byte
extern sscanf:near
public _ZN11CFileLoader15LoadClumpObjectEPKc
public loc_5b4078
.text segment byte public use32 'CODE'
_ZN11CFileLoader15LoadClumpObjectEPKc:
sub esp, 034h
lea eax, [esp + 01Ch]
push eax
mov eax, dword ptr [esp + 03Ch]
lea ecx, [esp + 8]
push ecx
lea edx, [esp + 8]
push edx
push offset aDSS
push eax
mov dword ptr [esp + 014h], 0FFFFFFFFh
call near ptr sscanf
add esp, 014h
cmp eax, 3
je short loc_5b4078
or eax, 0FFFFFFFFh
add esp, 034h
ret
loc_5b4078:
db 08Bh,04Ch,024h,00h ; mov ecx, dword ptr [esp]
push esi
push ecx
call near ptr _ZN10CModelInfo13AddClumpModelEi
lea edx, [esp + 0Ch]
push edx
mov esi, eax
call near ptr _ZN7CKeyGen15GetUppercaseKeyEPKc
mov dword ptr [esi + 4], eax
add esp, 8
lea eax, [esp + 020h]
push eax
mov ecx, esi
call near ptr _ZN14CBaseModelInfo16SetTexDictionaryEPKc
push 0
push offset _ZN14CTempColModels15ms_colModelBBoxE
mov ecx, esi
call near ptr _ZN14CBaseModelInfo11SetColModelEP9CColModelb
mov eax, dword ptr [esp + 4]
pop esi
add esp, 034h
ret
db 090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
