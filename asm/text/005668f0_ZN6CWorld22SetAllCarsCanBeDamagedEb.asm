.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN6CPools15ms_pVehiclePoolE:byte
public _ZN6CWorld22SetAllCarsCanBeDamagedEb
public loc_566910
public loc_566933
public loc_566940
.text segment byte public use32 'CODE'
_ZN6CWorld22SetAllCarsCanBeDamagedEb:
push ebp
push esi
mov esi, dword ptr ds:[_ZN6CPools15ms_pVehiclePoolE]
mov ebp, dword ptr [esi + 8]
xor ecx, ecx
test ebp, ebp
jle short loc_566940
mov dl, byte ptr [esp + 0Ch]
push ebx
push edi
xor edi, edi
db 08Dh,0A4h,024h,00h,00h,00h,00h ; lea esp, [esp]
loc_566910:
mov eax, dword ptr [esi + 4]
cmp byte ptr [ecx + eax*1], 0
js short loc_566933
mov eax, dword ptr [esi]
add eax, edi
je short loc_566933
mov bl, dl
shl bl, 5
xor bl, byte ptr [eax + 042Ah]
and bl, 020h
xor byte ptr [eax + 042Ah], bl
loc_566933:
inc ecx
add edi, 0A18h
cmp ecx, ebp
jl short loc_566910
pop edi
pop ebx
loc_566940:
pop esi
pop ebp
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
