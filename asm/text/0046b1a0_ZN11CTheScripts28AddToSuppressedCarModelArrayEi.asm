.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN11CTheScripts23SuppressedVehicleModelsE:byte
public _ZN11CTheScripts28AddToSuppressedCarModelArrayEi
public loc_46b1b0
public loc_46b1d0
public loc_46b1e4
public loc_46b1e6
public loc_46b1ea
public loc_46b1f5
.text segment byte public use32 'CODE'
_ZN11CTheScripts28AddToSuppressedCarModelArrayEi:
push esi
mov esi, dword ptr [esp + 8]
xor al, al
jmp short loc_46b1b0
db 08Dh,0A4h,024h,00h,00h,00h,00h ; lea esp, [esp]
loc_46b1b0:
movzx ecx, al
cmp dword ptr [ecx*4 + _ZN11CTheScripts23SuppressedVehicleModelsE], esi
je short loc_46b1f5
inc al
cmp al, 028h
jb short loc_46b1b0
xor al, al
xor cl, cl
or edx, 0FFFFFFFFh
push edi
db 08Dh,09Bh,00h,00h,00h,00h ; lea ebx, [ebx]
loc_46b1d0:
test cl, cl
jne short loc_46b1ea
movzx edi, al
cmp dword ptr [edi*4 + _ZN11CTheScripts23SuppressedVehicleModelsE], edx
jne short loc_46b1e4
mov cl, 1
jmp short loc_46b1e6
loc_46b1e4:
inc al
loc_46b1e6:
cmp al, 028h
jb short loc_46b1d0
loc_46b1ea:
movzx edx, al
pop edi
mov dword ptr [edx*4 + _ZN11CTheScripts23SuppressedVehicleModelsE], esi
loc_46b1f5:
pop esi
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
