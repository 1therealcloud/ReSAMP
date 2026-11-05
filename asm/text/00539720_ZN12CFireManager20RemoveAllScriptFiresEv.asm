.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN10FxSystem_c4KillEv:near
extern _ZN7CEntity19CleanUpOldReferenceEPPS_:near
public _ZN12CFireManager20RemoveAllScriptFiresEv
public loc_539730
public loc_539759
public loc_539770
public loc_53977a
public loc_539786
public loc_539788
.text segment byte public use32 'CODE'
_ZN12CFireManager20RemoveAllScriptFiresEv:
push ebx
push esi
push edi
lea esi, [ecx + 010h]
mov ebx, 03Ch
xor edi, edi
db 08Dh,049h,00h ; lea ecx, [ecx]
loc_539730:
mov al, byte ptr [esi - 010h]
test al, 2
je short loc_539788
and al, 0FDh
test al, 1
mov byte ptr [esi - 010h], al
je short loc_539788
mov ecx, dword ptr [esi + 014h]
and al, 0F6h
or al, 010h
cmp ecx, edi
mov dword ptr [esi + 8], edi
mov byte ptr [esi - 010h], al
je short loc_539759
call near ptr _ZN10FxSystem_c4KillEv
mov dword ptr [esi + 014h], edi
loc_539759:
mov ecx, dword ptr [esi]
cmp ecx, edi
je short loc_539788
mov al, byte ptr [ecx + 036h]
and al, 7
cmp al, 3
jne short loc_539770
mov dword ptr [ecx + 0730h], edi
jmp short loc_53977a
loc_539770:
cmp al, 2
jne short loc_53977a
mov dword ptr [ecx + 0490h], edi
loc_53977a:
mov ecx, dword ptr [esi]
cmp ecx, edi
je short loc_539786
push esi
call near ptr _ZN7CEntity19CleanUpOldReferenceEPPS_
loc_539786:
mov dword ptr [esi], edi
loc_539788:
add esi, 028h
dec ebx
jne short loc_539730
pop edi
pop esi
pop ebx
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
