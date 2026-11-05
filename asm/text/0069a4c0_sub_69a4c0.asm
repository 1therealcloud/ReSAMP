.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZNK7CWeapon11IsTypeMeleeEv:near
extern sub_699e20:near
public sub_69a4c0
public loc_69a4e0
public loc_69a50b
public loc_69a513
public loc_69a51e
.text segment byte public use32 'CODE'
sub_69a4c0:
push ebx
push ebp
push edi
mov edi, dword ptr [esp + 010h]
mov eax, dword ptr [edi]
xor ebp, ebp
test eax, eax
mov ebx, ecx
jle short loc_69a51e
push esi
lea esi, [edi + 4]
jmp short loc_69a4e0
db 08Dh,0A4h,024h,00h,00h,00h,00h ; lea esp, [esp]
mov edi, edi
loc_69a4e0:
mov eax, dword ptr [esi]
movsx ecx, byte ptr [eax + 0718h]
imul ecx, ecx, 01Ch
lea ecx, [ecx + eax*1 + 05A0h]
call near ptr _ZNK7CWeapon11IsTypeMeleeEv
test al, al
jne short loc_69a513
mov eax, dword ptr [ebx]
cmp eax, 01Eh
jge short loc_69a50b
mov edx, dword ptr [esi]
mov dword ptr [ebx + eax*4 + 4], edx
inc dword ptr [ebx]
loc_69a50b:
mov dword ptr [esi], 0
dec dword ptr [edi]
loc_69a513:
mov eax, dword ptr [edi]
inc ebp
add esi, 4
cmp ebp, eax
jl short loc_69a4e0
pop esi
loc_69a51e:
mov ecx, edi
call near ptr sub_699e20
pop edi
pop ebp
pop ebx
ret 4
db 090h,090h,090h,090h,090h
.text ends
end
