.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern Pads:byte
extern _ZN4CPad7GetHornEv:near
extern _ZNK8CVehicle9UsesSirenEv:near
extern unk_b73569:byte
extern unk_b7356e:byte
public _ZN8CVehicle19ProcessSirenAndHornEb
public loc_6e09ba
public loc_6e09c7
public loc_6e09f7
public loc_6e0a06
public loc_6e0a2b
public loc_6e0a41
.text segment byte public use32 'CODE'
_ZN8CVehicle19ProcessSirenAndHornEb:
push esi
push edi
mov esi, ecx
call near ptr _ZNK8CVehicle9UsesSirenEv
test al, al
je near ptr loc_6e0a06
movzx ecx, byte ptr ds:[unk_b7356e]
mov al, byte ptr [ecx + unk_b73569]
test al, al
lea eax, [ecx + 4]
mov edi, 5
cdq
jne short loc_6e09c7
idiv edi
mov al, byte ptr [edx + unk_b73569]
test al, al
je short loc_6e09f7
lea eax, [ecx + 1]
cdq
mov ecx, edi
idiv ecx
mov al, byte ptr [edx + unk_b73569]
test al, al
jne short loc_6e09f7
mov al, byte ptr [esi + 042Dh]
test al, al
mov dword ptr [esi + 0514h], 0
jns short loc_6e09ba
and al, 07Fh
pop edi
mov byte ptr [esi + 042Dh], al
pop esi
ret 4
loc_6e09ba:
or al, 080h
pop edi
mov byte ptr [esi + 042Dh], al
pop esi
ret 4
loc_6e09c7:
idiv edi
mov al, byte ptr [edx + unk_b73569]
test al, al
je short loc_6e09f7
lea eax, [ecx + 3]
cdq
mov ecx, 5
idiv ecx
mov al, byte ptr [edx + unk_b73569]
test al, al
je short loc_6e09f7
pop edi
mov dword ptr [esi + 0514h], 1
pop esi
ret 4
loc_6e09f7:
pop edi
mov dword ptr [esi + 0514h], 0
pop esi
ret 4
loc_6e0a06:
mov al, byte ptr [esp + 0Ch]
test al, al
je short loc_6e0a41
mov ax, word ptr [esi + 045Ch]
test ax, ax
je short loc_6e0a2b
db 066h,03Dh,0FFh,0FFh ; cmp ax, 0xffff
je short loc_6e0a2b
mov dl, byte ptr [esi + 036h]
and dl, 0F8h
cmp dl, 028h
jne short loc_6e0a41
loc_6e0a2b:
mov ecx, offset Pads
call near ptr _ZN4CPad7GetHornEv
neg al
sbb eax, eax
neg eax
mov dword ptr [esi + 0514h], eax
loc_6e0a41:
pop edi
pop esi
ret 4
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
