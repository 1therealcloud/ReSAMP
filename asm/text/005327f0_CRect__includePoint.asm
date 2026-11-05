.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public CRect__includePoint
public loc_532803
public loc_532818
public loc_53282d
public loc_532844
.text segment byte public use32 'CODE'
CRect__includePoint:
fld dword ptr [esp + 4]
fcomp dword ptr [ecx]
fnstsw ax
test ah, 5
jp short loc_532803
mov eax, dword ptr [esp + 4]
mov dword ptr [ecx], eax
loc_532803:
fld dword ptr [esp + 4]
fcomp dword ptr [ecx + 8]
fnstsw ax
test ah, 041h
jne short loc_532818
mov edx, dword ptr [esp + 4]
mov dword ptr [ecx + 8], edx
loc_532818:
fld dword ptr [esp + 8]
fcomp dword ptr [ecx + 0Ch]
fnstsw ax
test ah, 5
jp short loc_53282d
mov eax, dword ptr [esp + 8]
mov dword ptr [ecx + 0Ch], eax
loc_53282d:
fld dword ptr [esp + 8]
fcomp dword ptr [ecx + 4]
fnstsw ax
test ah, 041h
mov eax, ecx
jne short loc_532844
mov edx, dword ptr [esp + 8]
mov dword ptr [ecx + 4], edx
loc_532844:
ret 8
db 090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
