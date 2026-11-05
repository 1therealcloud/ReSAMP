.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _ZN17InteriorManager_c15SetEntryExitPtrEP10CEntryExit
public loc_598191
public loc_598195
public loc_5981dd
public loc_59820e
public loc_598233
.text segment byte public use32 'CODE'
_ZN17InteriorManager_c15SetEntryExitPtrEP10CEntryExit:
mov edx, dword ptr [esp + 4]
mov eax, dword ptr [edx + 038h]
test eax, eax
je short loc_598191
movzx eax, byte ptr [eax + 032h]
jmp short loc_598195
loc_598191:
movzx eax, byte ptr [edx + 032h]
loc_598195:
test eax, eax
je near ptr loc_598233
fld dword ptr [edx + 0Ch]
fcomp dword ptr [ecx + 04744h]
fnstsw ax
test ah, 044h
jp short loc_5981dd
fld dword ptr [edx + 014h]
fcomp dword ptr [ecx + 0474Ch]
fnstsw ax
test ah, 044h
jp short loc_5981dd
fld dword ptr [edx + 8]
fcomp dword ptr [ecx + 04740h]
fnstsw ax
test ah, 044h
jp short loc_5981dd
fld dword ptr [edx + 010h]
fcomp dword ptr [ecx + 04748h]
fnstsw ax
test ah, 044h
jnp short loc_59820e
loc_5981dd:
mov dword ptr [ecx + 043A8h], 0
mov dword ptr [ecx + 042A4h], 0
mov eax, 01010101h
mov dword ptr [ecx + 0472Ch], eax
mov dword ptr [ecx + 04730h], eax
mov dword ptr [ecx + 04734h], eax
mov dword ptr [ecx + 04738h], eax
loc_59820e:
mov dword ptr [ecx + 0473Ch], edx
add edx, 8
mov eax, dword ptr [edx]
add ecx, 04740h
mov dword ptr [ecx], eax
mov eax, dword ptr [edx + 4]
mov dword ptr [ecx + 4], eax
mov eax, dword ptr [edx + 8]
mov dword ptr [ecx + 8], eax
mov edx, dword ptr [edx + 0Ch]
mov dword ptr [ecx + 0Ch], edx
loc_598233:
ret 4
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
