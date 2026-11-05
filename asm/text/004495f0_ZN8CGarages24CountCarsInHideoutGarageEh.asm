.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN6CPools15ms_pVehiclePoolE:byte
extern _ZN7CGarage19IsPointInsideGarageE7CVector:near
public _ZN8CGarages24CountCarsInHideoutGarageEh
public loc_44961c
public loc_449643
public loc_449646
public loc_44966c
public loc_449674
.text segment byte public use32 'CODE'
_ZN8CGarages24CountCarsInHideoutGarageEh:
sub esp, 8
push ebx
push ebp
push esi
push edi
mov edi, dword ptr ds:[_ZN6CPools15ms_pVehiclePoolE]
mov edx, dword ptr [edi + 8]
xor eax, eax
test edx, edx
mov dword ptr [esp + 014h], ecx
mov dword ptr [esp + 010h], eax
je short loc_449674
mov ebx, dword ptr [edi + 4]
mov esi, edx
imul esi, esi, 0A18h
lea esp, [esp]
loc_44961c:
mov al, byte ptr [edx + ebx*1 - 1]
dec edx
sub esi, 0A18h
test al, al
js short loc_44966c
mov eax, dword ptr [edi]
add eax, esi
je short loc_44966c
cmp eax, dword ptr [esp + 01Ch]
je short loc_44966c
mov ecx, dword ptr [eax + 014h]
test ecx, ecx
je short loc_449643
lea eax, [ecx + 030h]
jmp short loc_449646
loc_449643:
add eax, 4
loc_449646:
mov ebp, dword ptr [eax]
sub esp, 0Ch
mov ecx, esp
mov dword ptr [ecx], ebp
mov ebp, dword ptr [eax + 4]
mov eax, dword ptr [eax + 8]
mov dword ptr [ecx + 4], ebp
mov dword ptr [ecx + 8], eax
mov ecx, dword ptr [esp + 020h]
call near ptr _ZN7CGarage19IsPointInsideGarageE7CVector
test al, al
je short loc_44966c
inc dword ptr [esp + 010h]
loc_44966c:
test edx, edx
jne short loc_44961c
mov eax, dword ptr [esp + 010h]
loc_449674:
pop edi
pop esi
pop ebp
pop ebx
add esp, 8
ret 4
db 08Eh,0FBh,0FFh,076h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
db 090h,090h
.text ends
end
