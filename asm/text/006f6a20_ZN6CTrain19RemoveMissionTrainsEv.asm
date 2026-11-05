.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _Z17FindPlayerVehicleib:near
extern _ZN6CPools15ms_pVehiclePoolE:byte
extern _ZN6CWorld6RemoveEP7CEntity:near
public _ZN6CTrain19RemoveMissionTrainsEv
public loc_6f6a40
public loc_6f6a8b
public loc_6f6a91
.text segment byte public use32 'CODE'
_ZN6CTrain19RemoveMissionTrainsEv:
push ebx
mov ebx, dword ptr ds:[_ZN6CPools15ms_pVehiclePoolE]
push edi
mov edi, dword ptr [ebx + 8]
test edi, edi
je short loc_6f6a91
push ebp
mov ebp, edi
push esi
imul ebp, ebp, 0A18h
db 08Dh,0A4h,024h,00h,00h,00h,00h ; lea esp, [esp]
loc_6f6a40:
mov eax, dword ptr [ebx + 4]
mov cl, byte ptr [edi + eax*1 - 1]
dec edi
sub ebp, 0A18h
test cl, cl
js short loc_6f6a8b
mov esi, dword ptr [ebx]
add esi, ebp
je short loc_6f6a8b
cmp dword ptr [esi + 0590h], 6
jne short loc_6f6a8b
push 0
push -1
call near ptr _Z17FindPlayerVehicleib
add esp, 8
cmp esi, eax
je short loc_6f6a8b
test byte ptr [esi + 05B8h], 020h
je short loc_6f6a8b
push esi
call near ptr _ZN6CWorld6RemoveEP7CEntity
mov edx, dword ptr [esi]
add esp, 4
push 1
mov ecx, esi
call dword ptr [edx]
loc_6f6a8b:
test edi, edi
jne short loc_6f6a40
pop esi
pop ebp
loc_6f6a91:
pop edi
pop ebx
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
