.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN7CEntity17RegisterReferenceEPPS_:near
extern _ZN7CEntity19CleanUpOldReferenceEPPS_:near
public _sub_6022A0
public loc_6022b0
public loc_6022c4
public loc_6022d8
public loc_6022e4
public loc_6022f3
public loc_6022fa
public loc_602310
.text segment byte public use32 'CODE'
_sub_6022A0:
mov edx, dword ptr [esp + 4]
push ebx
mov ebx, ecx
push esi
xor eax, eax
lea ecx, [ebx + 0288h]
loc_6022b0:
cmp dword ptr [ecx], edx
je short loc_6022c4
inc eax
add ecx, 4
cmp eax, 3
jl short loc_6022b0
pop esi
xor al, al
pop ebx
ret 4
loc_6022c4:
cmp eax, 2
jge short loc_6022fa
push edi
mov edi, 2
lea esi, [ebx + eax*4 + 0288h]
sub edi, eax
loc_6022d8:
mov ecx, dword ptr [esi]
test ecx, ecx
je short loc_6022e4
push esi
call near ptr _ZN7CEntity19CleanUpOldReferenceEPPS_
loc_6022e4:
mov ecx, dword ptr [esi + 4]
test ecx, ecx
mov dword ptr [esi], ecx
je short loc_6022f3
push esi
call near ptr _ZN7CEntity17RegisterReferenceEPPS_
loc_6022f3:
add esi, 4
dec edi
jne short loc_6022d8
pop edi
loc_6022fa:
mov ecx, dword ptr [ebx + 0290h]
test ecx, ecx
lea esi, [ebx + 0290h]
je short loc_602310
push esi
call near ptr _ZN7CEntity19CleanUpOldReferenceEPPS_
loc_602310:
mov dword ptr [esi], 0
pop esi
mov al, 1
pop ebx
ret 4
db 090h,090h,090h
.text ends
end
