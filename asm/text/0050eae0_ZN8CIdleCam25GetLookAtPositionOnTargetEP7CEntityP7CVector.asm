.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_858b8c:byte
extern unk_8ccc8c:byte
public _ZN8CIdleCam25GetLookAtPositionOnTargetEP7CEntityP7CVector
public loc_50eaf0
public loc_50eaf3
public loc_50eb26
public loc_50eb35
public loc_50eb41
.text segment byte public use32 'CODE'
_ZN8CIdleCam25GetLookAtPositionOnTargetEP7CEntityP7CVector:
mov ecx, dword ptr [esp + 4]
mov eax, dword ptr [ecx + 014h]
test eax, eax
je short loc_50eaf0
add eax, 030h
jmp short loc_50eaf3
loc_50eaf0:
lea eax, [ecx + 4]
loc_50eaf3:
mov edx, dword ptr [esp + 8]
push esi
push edi
mov edi, dword ptr [eax]
mov esi, edx
mov dword ptr [esi], edi
mov edi, dword ptr [eax + 4]
mov dword ptr [esi + 4], edi
mov eax, dword ptr [eax + 8]
mov dword ptr [esi + 8], eax
mov al, byte ptr [ecx + 036h]
and al, 7
cmp al, 3
pop edi
pop esi
jne short loc_50eb41
mov ecx, dword ptr [ecx + 0598h]
cmp ecx, 016h
je short loc_50eb26
cmp ecx, 5
jne short loc_50eb35
loc_50eb26:
fld dword ptr ds:[unk_8ccc8c]
fadd dword ptr [edx + 8]
fstp dword ptr [edx + 8]
ret 8
loc_50eb35:
fld dword ptr [edx + 8]
fadd dword ptr ds:[unk_858b8c]
fstp dword ptr [edx + 8]
loc_50eb41:
ret 8
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
