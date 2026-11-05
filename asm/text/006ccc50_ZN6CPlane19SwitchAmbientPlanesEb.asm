.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN6CPlane15GenPlane_ActiveE:byte
extern _ZN6CPools15ms_pVehiclePoolE:byte
extern _ZN6CWorld6RemoveEP7CEntity:near
public _ZN6CPlane19SwitchAmbientPlanesEb
public loc_6ccc80
public loc_6ccca8
public loc_6cccc6
public loc_6ccccc
public loc_6cccd5
.text segment byte public use32 'CODE'
_ZN6CPlane19SwitchAmbientPlanesEb:
mov al, byte ptr ds:[_ZN6CPlane15GenPlane_ActiveE]
test al, al
push ebx
push edi
je short loc_6cccd5
mov cl, byte ptr [esp + 0Ch]
test cl, cl
jne short loc_6ccccc
mov ebx, dword ptr ds:[_ZN6CPools15ms_pVehiclePoolE]
mov edi, dword ptr [ebx + 8]
test edi, edi
je short loc_6ccccc
push ebp
mov ebp, edi
push esi
imul ebp, ebp, 0A18h
db 08Dh,09Bh,00h,00h,00h,00h ; lea ebx, [ebx]
loc_6ccc80:
mov eax, dword ptr [ebx + 4]
mov dl, byte ptr [edi + eax*1 - 1]
dec edi
sub ebp, 0A18h
test dl, dl
js short loc_6cccc6
mov esi, dword ptr [ebx]
add esi, ebp
je short loc_6cccc6
mov eax, dword ptr [esi + 0594h]
cmp eax, 3
je short loc_6ccca8
cmp eax, 4
jne short loc_6cccc6
loc_6ccca8:
cmp byte ptr [esi + 04A4h], 1
jne short loc_6cccc6
push esi
call near ptr _ZN6CWorld6RemoveEP7CEntity
mov edx, dword ptr [esi]
add esp, 4
push 1
mov ecx, esi
call dword ptr [edx]
mov cl, byte ptr [esp + 014h]
loc_6cccc6:
test edi, edi
jne short loc_6ccc80
pop esi
pop ebp
loc_6ccccc:
pop edi
mov byte ptr ds:[_ZN6CPlane15GenPlane_ActiveE], cl
pop ebx
ret
loc_6cccd5:
mov al, byte ptr [esp + 0Ch]
pop edi
mov byte ptr ds:[_ZN6CPlane15GenPlane_ActiveE], al
pop ebx
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
