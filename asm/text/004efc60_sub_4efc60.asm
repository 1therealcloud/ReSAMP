.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN7CEntity19CleanUpOldReferenceEPPS_:near
public sub_4efc60
public loc_4efc73
public loc_4efc9e
public loc_4efcae
.text segment byte public use32 'CODE'
sub_4efc60:
push ecx
push esi
push edi
lea esi, [ecx + 0Ch]
mov dword ptr [esp + 8], 012Ch
mov edi, 1
loc_4efc73:
cmp word ptr [esi + 050h], 0
je short loc_4efcae
mov ax, word ptr [esp + 010h]
cmp word ptr [esi - 8], ax
jne short loc_4efcae
mov al, byte ptr [esp + 014h]
test al, al
mov ecx, dword ptr [esi]
mov word ptr [esi + 060h], di
je short loc_4efc9e
and byte ptr [esi + 04Eh], 0FBh
mov dword ptr [esi - 4], 0
loc_4efc9e:
test ecx, ecx
je short loc_4efcae
push esi
call near ptr _ZN7CEntity19CleanUpOldReferenceEPPS_
mov dword ptr [esi], 0
loc_4efcae:
mov eax, dword ptr [esp + 8]
add esi, 074h
dec eax
mov dword ptr [esp + 8], eax
jne short loc_4efc73
pop edi
pop esi
pop ecx
ret 8
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
