.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN22CPedScriptedTaskRecord16ms_scriptedTasksE:byte
extern _ZN8CPedType13ms_apPedTypesE:byte
public _ZN22CPedScriptedTaskRecord9GetStatusEPK4CPedi
public loc_608721
public loc_60872a
public loc_60872f
public loc_60873c
.text segment byte public use32 'CODE'
_ZN22CPedScriptedTaskRecord9GetStatusEPK4CPedi:
mov edx, dword ptr [esp + 8]
push esi
mov esi, dword ptr [esp + 8]
or eax, 0FFFFFFFFh
mov ecx, offset _ZN22CPedScriptedTaskRecord16ms_scriptedTasksE
loc_608721:
cmp edx, -1
je short loc_60872a
cmp dword ptr [ecx], edx
jne short loc_60872f
loc_60872a:
cmp dword ptr [ecx + 0Ch], esi
je short loc_60873c
loc_60872f:
add ecx, 014h
cmp ecx, offset _ZN8CPedType13ms_apPedTypesE
jl short loc_608721
pop esi
ret
loc_60873c:
mov eax, dword ptr [ecx + 010h]
pop esi
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
