.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _Z20RpClumpForAllAtomicsP7RpClumpPFP8RpAtomicS2_PvES3_:near
extern _ZN17CVehicleModelInfo22SetEditableMaterialsCBEP8RpAtomicPv:near
extern materialRestoreData:byte
public _ZN17CVehicleModelInfo20SetEditableMaterialsEP7RpClump
.text segment byte public use32 'CODE'
_ZN17CVehicleModelInfo20SetEditableMaterialsEP7RpClump:
push ecx
mov ecx, dword ptr [esp + 8]
db 08Dh,044h,024h,00h ; lea eax, [esp]
push eax
push offset _ZN17CVehicleModelInfo22SetEditableMaterialsCBEP8RpAtomicPv
push ecx
mov dword ptr [esp + 0Ch], offset materialRestoreData
call near ptr _Z20RpClumpForAllAtomicsP7RpClumpPFP8RpAtomicS2_PvES3_
mov edx, dword ptr [esp + 0Ch]
mov dword ptr [edx], 0
add esp, 010h
ret
db 090h,090h,090h,090h,090h
.text ends
end
