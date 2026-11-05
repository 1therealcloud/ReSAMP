.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _Z17FindPlayerVehicleib:near
extern _ZN6CPools15ms_pVehiclePoolE:byte
public _ZN6CTrain20ReleaseMissionTrainsEv
public loc_6f6b80
public loc_6f6bb8
public loc_6f6bbe
.text segment byte public use32 'CODE'
_ZN6CTrain20ReleaseMissionTrainsEv:
push ebx
mov ebx, dword ptr ds:[_ZN6CPools15ms_pVehiclePoolE]
push edi
mov edi, dword ptr [ebx + 8]
test edi, edi
je short loc_6f6bbe
push ebp
mov ebp, edi
push esi
imul ebp, ebp, 0A18h
db 08Dh,0A4h,024h,00h,00h,00h,00h ; lea esp, [esp]
loc_6f6b80:
mov eax, dword ptr [ebx + 4]
mov cl, byte ptr [edi + eax*1 - 1]
dec edi
sub ebp, 0A18h
test cl, cl
js short loc_6f6bb8
mov esi, dword ptr [ebx]
add esi, ebp
je short loc_6f6bb8
cmp dword ptr [esi + 0590h], 6
jne short loc_6f6bb8
push 0
push -1
call near ptr _Z17FindPlayerVehicleib
add esp, 8
cmp esi, eax
je short loc_6f6bb8
and byte ptr [esi + 05B8h], 0DFh
loc_6f6bb8:
test edi, edi
jne short loc_6f6b80
pop esi
pop ebp
loc_6f6bbe:
pop edi
pop ebx
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
