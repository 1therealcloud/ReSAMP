.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _VehicleAudioProperties:byte
extern _ZN14CAEAudioEntity20m_pAudioEventVolumesE:byte
extern _ZN21CAEVehicleAudioEntity15RequestBankSlotEs:near
extern _ZNK8CVehicle9UsesSirenEv:near
extern unk_8cbd50:byte
public _ZN21CAEVehicleAudioEntity10InitialiseEP7CEntity
public loc_4f7720
public loc_4f77f9
public loc_4f7832
public loc_4f783b
public loc_4f7841
public loc_4f7858
public loc_4f787d
public loc_4f7890
public loc_4f78a3
public loc_4f78da
public loc_4f7904
public loc_4f7912
public loc_4f7934
public loc_4f7942
public loc_4f7954
public loc_4f796e
public loc_4f7970
public loc_4f7980
public loc_4f7987
public loc_4f7990
public loc_4f7998
public loc_4f7a20
.text segment byte public use32 'CODE'
_ZN21CAEVehicleAudioEntity10InitialiseEP7CEntity:
push ecx
mov edx, dword ptr [esp + 8]
push ebx
xor ebx, ebx
push ebp
mov ebp, ecx
push esi
or esi, 0FFFFFFFFh
mov dword ptr [ebp + 0144h], ebx
mov dword ptr [ebp + 4], edx
mov byte ptr [ebp + 0A5h], bl
mov byte ptr [ebp + 0A6h], bl
mov byte ptr [ebp + 0A7h], bl
mov byte ptr [ebp + 0A8h], bl
mov byte ptr [ebp + 0A9h], bl
mov byte ptr [ebp + 0AAh], bl
mov dword ptr [ebp + 0ACh], ebx
mov word ptr [ebp + 0E0h], si
mov word ptr [ebp + 0B2h], bx
mov word ptr [ebp + 07Ch], bx
mov word ptr [ebp + 0B4h], bx
mov dword ptr [ebp + 0B8h], ebx
mov byte ptr [ebp + 0BCh], bl
mov dword ptr [ebp + 0CCh], ebx
mov dword ptr [ebp + 0D0h], ebx
mov dword ptr [ebp + 0D4h], ebx
mov byte ptr [ebp + 0244h], bl
mov byte ptr [ebp + 0BDh], bl
mov word ptr [ebp + 0148h], si
mov word ptr [ebp + 014Ah], si
mov word ptr [ebp + 0154h], bx
mov word ptr [ebp + 014Eh], bx
mov word ptr [ebp + 014Ch], bx
xor eax, eax
lea ecx, [ebp + 0E8h]
loc_4f7720:
mov word ptr [ecx - 4], ax
mov dword ptr [ecx], ebx
inc eax
add ecx, 8
db 066h,03Dh,0Ch,00h ; cmp ax, 0xc
jl short loc_4f7720
mov eax, 0C2C80000h
mov dword ptr [ebp + 0C4h], eax
mov dword ptr [ebp + 0230h], eax
mov eax, 0BF800000h
mov word ptr [ebp + 0156h], si
mov word ptr [ebp + 015Ch], si
mov word ptr [ebp + 0164h], si
mov word ptr [ebp + 016Ch], si
mov dword ptr [ebp + 0234h], eax
mov dword ptr [ebp + 022Ch], eax
mov dword ptr [ebp + 0248h], eax
mov dword ptr [ebp + 0158h], ebx
mov dword ptr [ebp + 0160h], ebx
mov dword ptr [ebp + 0168h], ebx
mov dword ptr [ebp + 0170h], ebx
mov dword ptr [ebp + 0178h], ebx
mov dword ptr [ebp + 017Ch], ebx
mov dword ptr [ebp + 0180h], ebx
mov dword ptr [ebp + 0238h], ebx
mov dword ptr [ebp + 023Ch], 03F800000h
mov dword ptr [ebp + 0240h], ebx
mov ax, word ptr [edx + 022h]
movsx eax, ax
sub eax, 0190h
push edi
lea esi, [eax + eax*8]
lea edi, [ebp + 080h]
lea esi, [esi*4 + _VehicleAudioProperties]
mov ecx, 9
rep movsd
mov ecx, edx
call near ptr _ZNK8CVehicle9UsesSirenEv
mov byte ptr [ebp + 0C8h], al
movsx eax, byte ptr [ebp + 09Bh]
sub eax, 2
pop edi
jne short loc_4f77f9
mov byte ptr [ebp + 09Ah], 0Dh
loc_4f77f9:
mov eax, dword ptr ds:[_ZN14CAEAudioEntity20m_pAudioEventVolumesE]
movsx ecx, byte ptr [eax + 04Dh]
mov edx, dword ptr [esp + 014h]
mov dword ptr [esp + 0Ch], ecx
fild dword ptr [esp + 0Ch]
fstp dword ptr [ebp + 0D8h]
movsx eax, word ptr [edx + 022h]
add eax, 0FFFFFE40h
cmp eax, 087h
db 077h,017h ; ja 0x4f783b
db 0Fh,0B6h,080h ; movzx eax, byte ptr [eax + 0x4f7998]
dd offset loc_4f7998
db 0FFh,024h,085h ; jmp dword ptr [eax*4 + 0x4f7990]
dd offset loc_4f7990
loc_4f7832:
mov byte ptr [ebp + 0B0h], 1
jmp short loc_4f7841
loc_4f783b:
mov byte ptr [ebp + 0B0h], bl
loc_4f7841:
movsx eax, byte ptr [ebp + 080h]
cmp eax, 9
db 0Fh,087h,036h,01h,00h,00h ; ja 0x4f7987
db 0FFh,024h,085h ; jmp dword ptr [eax*4 + 0x4f7a20]
dd offset loc_4f7a20
loc_4f7858:
fld dword ptr [ebp + 0D8h]
mov cx, word ptr [ebp + 082h]
fsub dword ptr ds:[unk_8cbd50]
mov word ptr [ebp + 0DEh], cx
fstp dword ptr [ebp + 0D8h]
jmp near ptr loc_4f7912
loc_4f787d:
mov dx, word ptr [ebp + 082h]
mov word ptr [ebp + 0DEh], dx
jmp near ptr loc_4f7942
loc_4f7890:
mov cx, word ptr [ebp + 082h]
mov word ptr [ebp + 0DEh], cx
jmp near ptr loc_4f7954
loc_4f78a3:
mov ax, word ptr [ebp + 084h]
db 066h,03Dh,0FFh,0FFh ; cmp ax, 0xffff
mov dx, word ptr [ebp + 082h]
mov word ptr [ebp + 0DCh], ax
mov word ptr [ebp + 0DEh], dx
je near ptr loc_4f7980
cmp byte ptr [ebp + 0A4h], bl
jne near ptr loc_4f7980
jmp near ptr loc_4f7970
loc_4f78da:
mov ax, word ptr [ebp + 084h]
mov cx, word ptr [ebp + 082h]
pop esi
mov word ptr [ebp + 0DCh], ax
mov word ptr [ebp + 0DEh], cx
mov byte ptr [ebp + 0A4h], 1
pop ebp
pop ebx
pop ecx
ret 4
loc_4f7904:
mov dx, word ptr [ebp + 082h]
mov word ptr [ebp + 0DEh], dx
loc_4f7912:
cmp byte ptr [ebp + 0A4h], bl
mov ax, word ptr [ebp + 084h]
mov word ptr [ebp + 0DCh], ax
jne short loc_4f7980
db 066h,03Dh,0FFh,0FFh ; cmp ax, 0xffff
je short loc_4f7980
cmp ax, 081h
jmp short loc_4f796e
loc_4f7934:
mov cx, word ptr [ebp + 082h]
mov word ptr [ebp + 0DEh], cx
loc_4f7942:
fld dword ptr [ebp + 0D8h]
fsub dword ptr ds:[unk_8cbd50]
fstp dword ptr [ebp + 0D8h]
loc_4f7954:
cmp byte ptr [ebp + 0A4h], bl
mov ax, word ptr [ebp + 084h]
mov word ptr [ebp + 0DCh], ax
jne short loc_4f7980
db 066h,03Dh,0FFh,0FFh ; cmp ax, 0xffff
loc_4f796e:
je short loc_4f7980
loc_4f7970:
push eax
call near ptr _ZN21CAEVehicleAudioEntity15RequestBankSlotEs
add esp, 4
mov word ptr [ebp + 0E0h], ax
loc_4f7980:
mov byte ptr [ebp + 0A4h], 1
loc_4f7987:
pop esi
pop ebp
pop ebx
pop ecx
ret 4
mov edi, edi
loc_4f7990:
dd offset loc_4f7832
dd offset loc_4f783b
loc_4f7998:
db 00h,01h,01h,01h,01h,01h,01h,01h,01h,00h,01h,01h,01h,01h,00h,01h
db 01h,01h,01h,01h,01h,01h,01h,01h,01h,01h,01h,01h,01h,01h,01h,01h
db 01h,01h,01h,01h,01h,00h,01h,01h,01h,01h,01h,01h,01h,01h,01h,01h
db 01h,01h,01h,01h,01h,01h,01h,01h,01h,01h,01h,01h,01h,01h,01h,01h
db 01h,01h,01h,01h,01h,01h,01h,01h,01h,01h,01h,01h,01h,01h,01h,01h
db 01h,01h,00h,01h,01h,01h,01h,01h,01h,01h,01h,00h,01h,01h,01h,01h
db 01h,01h,01h,01h,01h,01h,01h,01h,01h,01h,01h,01h,01h,01h,01h,01h
db 01h,01h,01h,01h,01h,01h,01h,01h,01h,01h,01h,00h,00h,01h,00h,01h
db 01h,01h,01h,01h,01h,01h,01h,00h
loc_4f7a20:
dd offset loc_4f7858
dd offset loc_4f787d
dd offset loc_4f7890
dd offset loc_4f7904
dd offset loc_4f78da
dd offset loc_4f78a3
dd offset loc_4f78da
dd offset loc_4f7987
dd offset loc_4f7904
dd offset loc_4f7934
db 090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
