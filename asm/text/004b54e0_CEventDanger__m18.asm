.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZNK19CPedGroupMembership9GetLeaderEv:near
public CEventDanger__m18
public loc_4b551b
public loc_4b551e
public loc_4b552a
public loc_4b552d
public loc_4b555d
.text segment byte public use32 'CODE'
CEventDanger__m18:
push esi
mov esi, ecx
mov eax, dword ptr [esi]
call dword ptr [eax + 028h]
test eax, eax
je short loc_4b555d
mov edx, dword ptr [esi]
mov ecx, esi
call dword ptr [edx + 028h]
mov al, byte ptr [eax + 036h]
and al, 7
cmp al, 3
jne short loc_4b555d
mov ecx, dword ptr [esp + 8]
add ecx, 8
call near ptr _ZNK19CPedGroupMembership9GetLeaderEv
test eax, eax
je short loc_4b555d
mov ecx, dword ptr [esi + 014h]
mov edx, dword ptr [ecx + 014h]
test edx, edx
je short loc_4b551b
add edx, 030h
jmp short loc_4b551e
loc_4b551b:
lea edx, [ecx + 4]
loc_4b551e:
mov ecx, dword ptr [eax + 014h]
test ecx, ecx
je short loc_4b552a
lea eax, [ecx + 030h]
jmp short loc_4b552d
loc_4b552a:
add eax, 4
loc_4b552d:
fld dword ptr [eax]
fsub dword ptr [edx]
fld dword ptr [eax + 4]
fsub dword ptr [edx + 4]
fld dword ptr [esi + 018h]
fld st(2)
fmul st(0), st(3)
fld st(2)
fmul st(0), st(3)
faddp st(1), st(0)
fld st(1)
fmul st(0), st(2)
fcompp
fstp st(0)
fnstsw ax
fstp st(0)
test ah, 5
fstp st(0)
jnp short loc_4b555d
mov al, 1
pop esi
ret 4
loc_4b555d:
xor al, al
pop esi
ret 4
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
