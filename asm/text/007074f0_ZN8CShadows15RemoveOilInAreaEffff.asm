.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_c4ac34:byte
extern unk_c4b6b4:byte
public _ZN8CShadows15RemoveOilInAreaEffff
public loc_7074f7
public loc_707502
public loc_70753b
.text segment byte public use32 'CODE'
_ZN8CShadows15RemoveOilInAreaEffff:
mov ecx, offset unk_c4ac34
xor dl, dl
loc_7074f7:
mov al, byte ptr [ecx + 02Eh]
cmp al, 8
je short loc_707502
cmp al, 4
jne short loc_70753b
loc_707502:
fld dword ptr [ecx - 4]
fcomp dword ptr [esp + 4]
fnstsw ax
test ah, 041h
jne short loc_70753b
fld dword ptr [ecx - 4]
fcomp dword ptr [esp + 8]
fnstsw ax
test ah, 5
jp short loc_70753b
fld dword ptr [ecx]
fcomp dword ptr [esp + 0Ch]
fnstsw ax
test ah, 041h
jne short loc_70753b
fld dword ptr [ecx]
fcomp dword ptr [esp + 010h]
fnstsw ax
test ah, 5
jp short loc_70753b
mov byte ptr [ecx + 02Eh], dl
loc_70753b:
add ecx, 038h
cmp ecx, offset unk_c4b6b4
jl short loc_7074f7
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
