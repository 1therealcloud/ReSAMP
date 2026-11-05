.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN7CGarage19IsPointInsideGarageE7CVector:near
extern _ZN8CGarages8aGaragesE:byte
extern unk_96ea78:byte
public _ZN8CGarages22IsPointWithinAnyGarageER7CVector
public loc_4489a0
public loc_4489c9
public loc_4489dc
.text segment byte public use32 'CODE'
_ZN8CGarages22IsPointWithinAnyGarageER7CVector:
push esi
mov esi, dword ptr [esp + 8]
push edi
mov edx, offset _ZN8CGarages8aGaragesE
jmp short loc_4489a0
nop
nop
nop
loc_4489a0:
mov al, byte ptr [edx + 04Ch]
test al, al
je short loc_4489c9
sub esp, 0Ch
mov eax, esi
mov edi, dword ptr [eax]
mov ecx, esp
mov dword ptr [ecx], edi
mov edi, dword ptr [eax + 4]
mov eax, dword ptr [eax + 8]
mov dword ptr [ecx + 4], edi
mov dword ptr [ecx + 8], eax
mov ecx, edx
call near ptr _ZN7CGarage19IsPointInsideGarageE7CVector
test al, al
jne short loc_4489dc
loc_4489c9:
add edx, 0D8h
cmp edx, offset unk_96ea78
jl short loc_4489a0
xor al, al
pop edi
pop esi
ret
loc_4489dc:
pop edi
mov al, 1
pop esi
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
