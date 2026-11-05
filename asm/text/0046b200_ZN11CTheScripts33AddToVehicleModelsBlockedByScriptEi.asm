.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN11CTheScripts28VehicleModelsBlockedByScriptE:byte
public _ZN11CTheScripts33AddToVehicleModelsBlockedByScriptEi
public loc_46b210
public loc_46b230
public loc_46b244
public loc_46b246
public loc_46b24a
public loc_46b255
.text segment byte public use32 'CODE'
_ZN11CTheScripts33AddToVehicleModelsBlockedByScriptEi:
push esi
mov esi, dword ptr [esp + 8]
xor al, al
jmp short loc_46b210
db 08Dh,0A4h,024h,00h,00h,00h,00h ; lea esp, [esp]
loc_46b210:
movzx ecx, al
cmp dword ptr [ecx*4 + _ZN11CTheScripts28VehicleModelsBlockedByScriptE], esi
je short loc_46b255
inc al
cmp al, 014h
jb short loc_46b210
xor al, al
xor cl, cl
or edx, 0FFFFFFFFh
push edi
db 08Dh,09Bh,00h,00h,00h,00h ; lea ebx, [ebx]
loc_46b230:
test cl, cl
jne short loc_46b24a
movzx edi, al
cmp dword ptr [edi*4 + _ZN11CTheScripts28VehicleModelsBlockedByScriptE], edx
jne short loc_46b244
mov cl, 1
jmp short loc_46b246
loc_46b244:
inc al
loc_46b246:
cmp al, 014h
jb short loc_46b230
loc_46b24a:
movzx edx, al
pop edi
mov dword ptr [edx*4 + _ZN11CTheScripts28VehicleModelsBlockedByScriptE], esi
loc_46b255:
pop esi
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
