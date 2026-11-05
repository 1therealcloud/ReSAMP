.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public CColStore__Resize
public loc_404213
public loc_404226
public loc_404239
public loc_40424e
.text segment byte public use32 'CODE'
CColStore__Resize:
mov edx, dword ptr [esp + 4]
fld dword ptr [edx]
fcomp dword ptr [ecx]
fnstsw ax
test ah, 5
jp short loc_404213
mov eax, dword ptr [edx]
mov dword ptr [ecx], eax
loc_404213:
fld dword ptr [edx + 8]
fcomp dword ptr [ecx + 8]
fnstsw ax
test ah, 041h
jne short loc_404226
mov eax, dword ptr [edx + 8]
mov dword ptr [ecx + 8], eax
loc_404226:
fld dword ptr [edx + 0Ch]
fcomp dword ptr [ecx + 0Ch]
fnstsw ax
test ah, 5
jp short loc_404239
mov eax, dword ptr [edx + 0Ch]
mov dword ptr [ecx + 0Ch], eax
loc_404239:
fld dword ptr [edx + 4]
fcomp dword ptr [ecx + 4]
fnstsw ax
test ah, 041h
mov eax, ecx
jne short loc_40424e
mov edx, dword ptr [edx + 4]
mov dword ptr [ecx + 4], edx
loc_40424e:
ret 4
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
