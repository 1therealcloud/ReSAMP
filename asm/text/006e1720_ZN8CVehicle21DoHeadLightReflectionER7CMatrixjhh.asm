.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN8CVehicle25DoHeadLightReflectionTwinER7CMatrix:near
extern _ZN8CVehicle27DoHeadLightReflectionSingleER7CMatrixh:near
public _ZN8CVehicle21DoHeadLightReflectionER7CMatrixjhh
public loc_6e1744
public loc_6e1753
public loc_6e1757
public loc_6e1763
public loc_6e1766
.text segment byte public use32 'CODE'
_ZN8CVehicle21DoHeadLightReflectionER7CMatrixjhh:
test byte ptr [esp + 8], 1
je short loc_6e1766
mov al, byte ptr [esp + 0Ch]
test al, al
mov al, byte ptr [esp + 010h]
je short loc_6e1753
test al, al
je short loc_6e1744
mov eax, dword ptr [esp + 4]
push eax
call near ptr _ZN8CVehicle25DoHeadLightReflectionTwinER7CMatrix
ret 010h
loc_6e1744:
mov edx, dword ptr [esp + 4]
push 0
push edx
call near ptr _ZN8CVehicle27DoHeadLightReflectionSingleER7CMatrixh
ret 010h
loc_6e1753:
test al, al
je short loc_6e1763
loc_6e1757:
mov eax, dword ptr [esp + 4]
push 1
push eax
call near ptr _ZN8CVehicle27DoHeadLightReflectionSingleER7CMatrixh
loc_6e1763:
ret 010h
loc_6e1766:
cmp word ptr [ecx + 022h], 0214h
jne short loc_6e1757
mov edx, dword ptr [esp + 4]
push edx
call near ptr _ZN8CVehicle25DoHeadLightReflectionTwinER7CMatrix
ret 010h
db 090h,090h,090h,090h,090h
.text ends
end
