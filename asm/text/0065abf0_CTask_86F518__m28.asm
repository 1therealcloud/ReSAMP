.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern CVector__MagnitudeSqr:near
extern CVector__OperatorMinus:near
extern CVector__Sub:near
extern _ZN4CPed3SayEtjfhhh:near
extern _ZNK12CTaskManager13GetActiveTaskEv:near
extern sub_46fe60:near
extern sub_5f3970:near
extern sub_658cc0:near
extern sub_658d20:near
extern sub_658db0:near
extern sub_65a020:near
extern sub_6d1bd0:near
extern unk_858fe8:byte
extern unk_86f440:byte
extern unk_86f444:byte
extern unk_86fc84:byte
extern unk_86fc88:byte
public CTask_86F518__m28
public loc_65ac23
public loc_65ac42
public loc_65ac45
public loc_65ac74
public loc_65aca2
public loc_65aca5
public loc_65acdc
public loc_65aced
public loc_65ad22
public loc_65ad25
public loc_65ad54
public loc_65ad76
public loc_65adbd
public loc_65add1
public loc_65ade9
public loc_65ae21
public loc_65ae9a
public loc_65ae9d
public loc_65aec8
public loc_65aee4
public loc_65aeef
public loc_65af00
public loc_65af14
.text segment byte public use32 'CODE'
CTask_86F518__m28:
sub esp, 020h
push ebx
push ebp
push esi
mov esi, ecx
mov ecx, dword ptr [esi + 8]
mov eax, dword ptr [ecx]
push edi
mov dword ptr [esp + 010h], ecx
call dword ptr [eax + 010h]
add eax, 0FFFFFD3Bh
cmp eax, 0C2h
db 0Fh,087h,0DAh,02h,00h,00h ; ja 0x65aeef
db 0Fh,0B6h,088h ; movzx ecx, byte ptr [eax + 0x65af14]
dd offset loc_65af14
db 0FFh,024h,08Dh ; jmp dword ptr [ecx*4 + 0x65af00]
dd offset loc_65af00
loc_65ac23:
mov edi, dword ptr [esp + 034h]
mov eax, dword ptr [edi + 046Ch]
test ah, 1
je near ptr loc_65aeef
mov eax, dword ptr [edi + 014h]
test eax, eax
je short loc_65ac42
add eax, 030h
jmp short loc_65ac45
loc_65ac42:
lea eax, [edi + 4]
loc_65ac45:
push eax
mov ecx, esi
call near ptr sub_658cc0
mov eax, dword ptr [esi + 018h]
test eax, eax
je near ptr loc_65aeef
mov byte ptr [eax + 4], 1
mov edx, dword ptr [esi + 018h]
mov eax, dword ptr [edx]
push eax
push edi
mov ecx, esi
call near ptr sub_658d20
push 02C6h
jmp near ptr loc_65aee4
loc_65ac74:
mov edi, dword ptr [esp + 034h]
mov eax, dword ptr [edi + 046Ch]
test ah, 1
je near ptr loc_65aeef
mov eax, dword ptr [esi + 018h]
test eax, eax
je short loc_65acdc
cmp dword ptr [eax], 0
je short loc_65acdc
mov eax, dword ptr [esi + 0Ch]
mov ecx, dword ptr [eax + 014h]
test ecx, ecx
je short loc_65aca2
lea eax, [ecx + 030h]
jmp short loc_65aca5
loc_65aca2:
add eax, 4
loc_65aca5:
lea ecx, [esi + 01Ch]
push ecx
push eax
lea ecx, [esp + 020h]
call near ptr CVector__OperatorMinus
lea ecx, [esp + 018h]
call near ptr CVector__MagnitudeSqr
fld dword ptr ds:[unk_86f440]
fmul dword ptr ds:[unk_86f440]
fcompp
fnstsw ax
test ah, 041h
jne near ptr loc_65aeef
mov ecx, edi
jmp near ptr loc_65aec8
loc_65acdc:
mov dword ptr [esi + 018h], 0
push 02C7h
jmp near ptr loc_65aee4
loc_65aced:
mov eax, dword ptr [esi + 018h]
test eax, eax
je near ptr loc_65add1
cmp dword ptr [eax], 0
je near ptr loc_65add1
mov eax, dword ptr [esi + 8]
cmp dword ptr [eax + 0Ch], 4
mov dword ptr [esp + 014h], eax
je near ptr loc_65aeef
mov ebx, dword ptr [esp + 034h]
mov eax, dword ptr [ebx + 014h]
test eax, eax
je short loc_65ad22
add eax, 030h
jmp short loc_65ad25
loc_65ad22:
lea eax, [ebx + 4]
loc_65ad25:
push eax
lea ebp, [esi + 01Ch]
lea edx, [esp + 028h]
push ebp
push edx
call near ptr CVector__Sub
add esp, 0Ch
mov ecx, eax
call near ptr CVector__MagnitudeSqr
fcomp dword ptr ds:[unk_858fe8]
fnstsw ax
test ah, 5
jp near ptr loc_65aeef
mov edi, 0E0h
loc_65ad54:
mov eax, dword ptr [ebx + 047Ch]
mov eax, dword ptr [edi + eax*1]
test eax, eax
je short loc_65ad76
mov ecx, dword ptr ds:[unk_86f444]
push ecx
push ebp
push eax
call near ptr sub_5f3970
add esp, 0Ch
test al, al
jne short loc_65adbd
loc_65ad76:
add edi, 4
cmp edi, 0120h
jl short loc_65ad54
mov edx, dword ptr [esi + 018h]
mov eax, dword ptr [edx]
push eax
push ebx
mov ecx, esi
call near ptr sub_658d20
mov ecx, dword ptr [esp + 014h]
mov dword ptr [ecx + 0Ch], 4
mov edx, dword ptr ds:[unk_86fc88]
mov eax, dword ptr ds:[unk_86fc84]
push 0
push edx
push eax
push ebp
call near ptr sub_46fe60
mov eax, dword ptr [esp + 010h]
pop edi
pop esi
pop ebp
pop ebx
add esp, 020h
ret 4
loc_65adbd:
push 0
push ebx
mov ecx, esi
call near ptr sub_65a020
pop edi
pop esi
pop ebp
pop ebx
add esp, 020h
ret 4
loc_65add1:
mov ecx, dword ptr [esp + 034h]
push 0
push ecx
mov ecx, esi
call near ptr sub_65a020
pop edi
pop esi
pop ebp
pop ebx
add esp, 020h
ret 4
loc_65ade9:
mov ebx, dword ptr [esp + 034h]
mov eax, dword ptr [ebx + 046Ch]
test ah, 1
je near ptr loc_65aeef
mov al, byte ptr [esi + 014h]
test al, al
je short loc_65ae21
mov edx, dword ptr [esi + 010h]
mov ecx, dword ptr [esi + 0Ch]
push edx
call near ptr sub_6d1bd0
test al, al
je near ptr loc_65aeef
push 02C7h
jmp near ptr loc_65aee4
loc_65ae21:
mov al, byte ptr [esi + 028h]
test al, al
jne near ptr loc_65aeef
mov eax, dword ptr [esi + 010h]
test eax, eax
je near ptr loc_65aeef
mov eax, dword ptr [eax + 047Ch]
lea ecx, [eax + 4]
call near ptr _ZNK12CTaskManager13GetActiveTaskEv
mov edi, eax
test edi, edi
je near ptr loc_65aeef
mov eax, dword ptr [edi]
mov ecx, edi
call dword ptr [eax + 010h]
cmp eax, 064h
jne near ptr loc_65aeef
mov eax, dword ptr [edi + 018h]
test eax, eax
je near ptr loc_65aeef
cmp dword ptr [eax], 0
je near ptr loc_65aeef
add edi, 01Ch
mov eax, dword ptr [edi]
lea edx, [esi + 01Ch]
mov ecx, edx
mov dword ptr [ecx], eax
mov eax, dword ptr [edi + 4]
mov dword ptr [ecx + 4], eax
mov eax, dword ptr [edi + 8]
mov dword ptr [ecx + 8], eax
mov eax, dword ptr [esi + 0Ch]
mov ecx, dword ptr [eax + 014h]
test ecx, ecx
je short loc_65ae9a
lea eax, [ecx + 030h]
jmp short loc_65ae9d
loc_65ae9a:
add eax, 4
loc_65ae9d:
push edx
push eax
lea ecx, [esp + 020h]
call near ptr CVector__OperatorMinus
lea ecx, [esp + 018h]
call near ptr CVector__MagnitudeSqr
fld dword ptr ds:[unk_86f440]
fmul dword ptr ds:[unk_86f440]
fcompp
fnstsw ax
test ah, 041h
jne short loc_65aeef
mov ecx, ebx
loc_65aec8:
push 0
push 0
push 0
push 03F800000h
push 0
push 0E7h
call near ptr _ZN4CPed3SayEtjfhhh
push 02C0h
loc_65aee4:
mov ecx, esi
call near ptr sub_658db0
mov dword ptr [esp + 010h], eax
loc_65aeef:
mov eax, dword ptr [esp + 010h]
pop edi
pop esi
pop ebp
pop ebx
add esp, 020h
ret 4
db 08Dh,049h,00h ; lea ecx, [ecx]
loc_65af00:
dd offset loc_65ade9
dd offset loc_65ac74
dd offset loc_65ac23
dd offset loc_65aced
dd offset loc_65aeef
loc_65af14:
db 00h,01h,02h,04h,04h,04h,04h,04h,04h,04h,04h,04h,04h,04h,04h,04h
db 04h,04h,04h,04h,04h,04h,04h,04h,04h,04h,04h,04h,04h,04h,04h,04h
db 04h,04h,04h,04h,04h,04h,04h,04h,04h,04h,04h,04h,04h,04h,04h,04h
db 04h,04h,04h,04h,04h,04h,04h,04h,04h,04h,04h,04h,04h,04h,04h,04h
db 04h,04h,04h,04h,04h,04h,04h,04h,04h,04h,04h,04h,04h,04h,04h,04h
db 04h,04h,04h,04h,04h,04h,04h,04h,04h,04h,04h,04h,04h,04h,04h,04h
db 04h,04h,04h,04h,04h,04h,04h,04h,04h,04h,04h,04h,04h,04h,04h,04h
db 04h,04h,04h,04h,04h,04h,04h,04h,04h,04h,04h,04h,04h,04h,04h,04h
db 04h,04h,04h,04h,04h,04h,04h,04h,04h,04h,04h,04h,04h,04h,04h,04h
db 04h,04h,04h,04h,04h,04h,04h,04h,04h,04h,04h,04h,04h,04h,04h,04h
db 04h,04h,04h,04h,04h,04h,04h,04h,04h,04h,04h,04h,04h,04h,04h,04h
db 04h,04h,04h,04h,04h,04h,04h,04h,04h,04h,04h,04h,04h,04h,04h,04h
db 04h,04h,03h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
