.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN10FxSystem_c4KillEv:near
extern _ZN7CEntity19CleanUpOldReferenceEPPS_:near
public _ZN12CFireManager8ShutdownEv
public loc_539de0
public loc_539e08
public loc_539e1f
public loc_539e29
public loc_539e35
public loc_539e37
.text segment byte public use32 'CODE'
_ZN12CFireManager8ShutdownEv:
push ebp
push esi
push edi
lea esi, [ecx + 010h]
mov ebp, 03Ch
xor edi, edi
db 08Dh,049h,00h ; lea ecx, [ecx]
loc_539de0:
mov dl, byte ptr [esi - 010h]
and dl, 0FDh
mov al, dl
test al, 1
mov byte ptr [esi - 010h], dl
je short loc_539e37
mov ecx, dword ptr [esi + 014h]
and al, 0F6h
or al, 010h
cmp ecx, edi
mov dword ptr [esi + 8], edi
mov byte ptr [esi - 010h], al
je short loc_539e08
call near ptr _ZN10FxSystem_c4KillEv
mov dword ptr [esi + 014h], edi
loc_539e08:
mov ecx, dword ptr [esi]
cmp ecx, edi
je short loc_539e37
mov al, byte ptr [ecx + 036h]
and al, 7
cmp al, 3
jne short loc_539e1f
mov dword ptr [ecx + 0730h], edi
jmp short loc_539e29
loc_539e1f:
cmp al, 2
jne short loc_539e29
mov dword ptr [ecx + 0490h], edi
loc_539e29:
mov ecx, dword ptr [esi]
cmp ecx, edi
je short loc_539e35
push esi
call near ptr _ZN7CEntity19CleanUpOldReferenceEPPS_
loc_539e35:
mov dword ptr [esi], edi
loc_539e37:
add esi, 028h
dec ebp
jne short loc_539de0
pop edi
pop esi
pop ebp
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
