.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN19CPedGroupMembership12RemoveMemberEi:near
extern _ZNK4CPed7IsAliveEv:near
extern _ZNK4CPed8IsPlayerEv:near
extern sub_5f6ae0:near
public _ZN19CPedGroupMembership7ProcessEv
public loc_5fba66
public loc_5fba88
public loc_5fba90
public loc_5fbaa2
public loc_5fbab2
public loc_5fbacd
public loc_5fbad8
public loc_5fbae0
public loc_5fbb02
public loc_5fbb0e
public loc_5fbb11
public loc_5fbb59
public loc_5fbb68
.text segment byte public use32 'CODE'
_ZN19CPedGroupMembership7ProcessEv:
push esi
push edi
mov esi, ecx
xor edi, edi
loc_5fba66:
mov ecx, dword ptr [esi + edi*4 + 4]
test ecx, ecx
je short loc_5fba90
call near ptr _ZNK4CPed7IsAliveEv
test al, al
jne short loc_5fba90
cmp edi, 7
jne short loc_5fba88
mov ecx, dword ptr [esi + 020h]
call near ptr _ZNK4CPed8IsPlayerEv
test al, al
jne short loc_5fba90
loc_5fba88:
push edi
mov ecx, esi
call near ptr _ZN19CPedGroupMembership12RemoveMemberEi
loc_5fba90:
inc edi
cmp edi, 8
jl short loc_5fba66
mov eax, dword ptr [esi + 020h]
test eax, eax
jne short loc_5fbad8
xor eax, eax
lea ecx, [esi + 4]
loc_5fbaa2:
cmp dword ptr [ecx], 0
jne short loc_5fbab2
inc eax
add ecx, 4
cmp eax, 7
jl short loc_5fbaa2
jmp short loc_5fbacd
loc_5fbab2:
cmp eax, -1
je short loc_5fbacd
mov edi, dword ptr [esi + eax*4 + 4]
push eax
mov ecx, esi
call near ptr _ZN19CPedGroupMembership12RemoveMemberEi
push 7
push edi
mov ecx, esi
call near ptr sub_5f6ae0
loc_5fbacd:
mov eax, dword ptr [esi + 020h]
test eax, eax
je near ptr loc_5fbb68
loc_5fbad8:
push ebx
push ebp
xor ebx, ebx
lea ebp, [esi + 4]
nop
loc_5fbae0:
mov edx, dword ptr [ebp]
test edx, edx
je short loc_5fbb59
mov eax, dword ptr [edx + 0474h]
test ah, 040h
jne short loc_5fbb59
mov edi, dword ptr [esi + 020h]
mov eax, dword ptr [edi + 014h]
test eax, eax
lea ecx, [eax + 030h]
jne short loc_5fbb02
lea ecx, [edi + 4]
loc_5fbb02:
mov eax, dword ptr [edx + 014h]
test eax, eax
je short loc_5fbb0e
add eax, 030h
jmp short loc_5fbb11
loc_5fbb0e:
lea eax, [edx + 4]
loc_5fbb11:
fld dword ptr [eax]
fsub dword ptr [ecx]
fld dword ptr [eax + 4]
fsub dword ptr [ecx + 4]
fld dword ptr [eax + 8]
fsub dword ptr [ecx + 8]
fld dword ptr [esi + 024h]
fld st(1)
fmul st(0), st(2)
fld st(3)
fmul st(0), st(4)
faddp st(1), st(0)
fld st(4)
fmul st(0), st(5)
faddp st(1), st(0)
fld st(1)
fmul st(0), st(2)
fcompp
fstp st(0)
fstp st(0)
fnstsw ax
fstp st(0)
test ah, 5
fstp st(0)
jp short loc_5fbb59
mov al, byte ptr [edx + 02Fh]
cmp al, byte ptr [edi + 02Fh]
jne short loc_5fbb59
push ebx
mov ecx, esi
call near ptr _ZN19CPedGroupMembership12RemoveMemberEi
loc_5fbb59:
inc ebx
add ebp, 4
cmp ebx, 7
jl near ptr loc_5fbae0
pop ebp
pop ebx
loc_5fbb68:
pop edi
pop esi
ret
db 090h,090h,090h,090h,090h
.text ends
end
