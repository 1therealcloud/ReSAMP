.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _Z32_rpMaterialListFindMaterialIndexPK14RpMaterialListPK10RpMaterial
public loc_74e435
public loc_74e444
public loc_74e445
.text segment byte public use32 'CODE'
_Z32_rpMaterialListFindMaterialIndexPK14RpMaterialListPK10RpMaterial:
mov ecx, dword ptr [esp + 4]
push esi
mov eax, dword ptr [ecx + 4]
test eax, eax
jle short loc_74e444
mov ecx, dword ptr [ecx]
mov edx, dword ptr [esp + 0Ch]
lea ecx, [ecx + eax*4]
loc_74e435:
mov esi, dword ptr [ecx - 4]
sub ecx, 4
dec eax
cmp esi, edx
je short loc_74e445
test eax, eax
jg short loc_74e435
loc_74e444:
dec eax
loc_74e445:
pop esi
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
