.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern CVector__MagnitudeSqr:near
extern CVector__Sub:near
extern _Z16FindPlayerWantedi:near
extern _ZN6CTimer22m_snTimeInMillisecondsE:byte
extern _ZN8CVehicle22ChangeLawEnforcerStateEh:near
extern _ZNK7CWanted17CanCopJoinPursuitEP7CCopPed:near
extern sub_68c9e0:near
extern unk_8599d0:byte
public _ZN20CTaskComplexCopInCar17CreateNextSubTaskEP4CPed
public loc_68fac6
public loc_68fae0
public loc_68fb37
public loc_68fb4d
public loc_68fb71
public loc_68fba5
public loc_68fbd5
public loc_68fc07
public loc_68fc0a
public loc_68fc16
public loc_68fc19
public loc_68fc51
public loc_68fc7d
public loc_68fca3
public loc_68fccb
public loc_68fcd6
public loc_68fce1
public loc_68fce9
public loc_68fd0a
public loc_68fd2d
public loc_68fd32
.text segment byte public use32 'CODE'
_ZN20CTaskComplexCopInCar17CreateNextSubTaskEP4CPed:
sub esp, 0Ch
push ebx
push esi
mov esi, ecx
mov eax, dword ptr [esi + 014h]
test eax, eax
push edi
je near ptr loc_68fd2d
cmp dword ptr [eax + 0530h], 037h
je near ptr loc_68fd2d
mov ecx, dword ptr [esi + 8]
mov eax, dword ptr [ecx]
call dword ptr [eax + 010h]
cmp eax, 02C5h
jg near ptr loc_68fb71
je near ptr loc_68fb4d
cmp eax, 02BCh
jl near ptr loc_68fd2d
cmp eax, 02BDh
jle short loc_68fae0
cmp eax, 02C0h
jne near ptr loc_68fd2d
test byte ptr [esi + 030h], 1
je short loc_68fac6
mov ecx, dword ptr [esp + 01Ch]
push ecx
push 044Fh
mov ecx, esi
call near ptr sub_68c9e0
pop edi
pop esi
pop ebx
add esp, 0Ch
ret 4
loc_68fac6:
mov edx, dword ptr [esp + 01Ch]
push edx
push 044Fh
mov ecx, esi
call near ptr sub_68c9e0
pop edi
pop esi
pop ebx
add esp, 0Ch
ret 4
loc_68fae0:
mov edi, dword ptr [esp + 01Ch]
mov eax, dword ptr [edi + 046Ch]
test ah, 1
je short loc_68fb37
mov ecx, dword ptr [edi + 058Ch]
test ecx, ecx
je short loc_68fb37
push 1
call near ptr _ZN8CVehicle22ChangeLawEnforcerStateEh
mov al, byte ptr [esi + 030h]
mov ecx, dword ptr [esi + 014h]
and al, 0FBh
mov byte ptr [esi + 030h], al
mov edx, dword ptr [ecx + 046Ch]
shr edx, 8
shl dl, 3
xor dl, al
and dl, 8
push edi
xor dl, al
push 02D4h
mov ecx, esi
mov byte ptr [esi + 030h], dl
call near ptr sub_68c9e0
pop edi
pop esi
pop ebx
add esp, 0Ch
ret 4
loc_68fb37:
push edi
push 044Fh
mov ecx, esi
call near ptr sub_68c9e0
pop edi
pop esi
pop ebx
add esp, 0Ch
ret 4
loc_68fb4d:
mov ecx, dword ptr [esp + 01Ch]
mov eax, dword ptr [esi + 0Ch]
push ecx
push 02C0h
mov ecx, esi
mov byte ptr [eax + 03BAh], 0
call near ptr sub_68c9e0
pop edi
pop esi
pop ebx
add esp, 0Ch
ret 4
loc_68fb71:
cmp eax, 02D4h
je near ptr loc_68fd0a
cmp eax, 044Fh
jne near ptr loc_68fd2d
mov ebx, dword ptr [esi + 8]
push -1
call near ptr _Z16FindPlayerWantedi
mov ecx, dword ptr [eax + 02Ch]
add esp, 4
test ecx, ecx
jne short loc_68fba5
mov eax, dword ptr [esp + 01Ch]
push eax
jmp near ptr loc_68fd32
loc_68fba5:
mov edi, dword ptr [esp + 01Ch]
push edi
mov ecx, eax
call near ptr _ZNK7CWanted17CanCopJoinPursuitEP7CCopPed
test al, al
je near ptr loc_68fce1
test byte ptr [ebx + 0Ch], 4
je near ptr loc_68fce1
mov ecx, dword ptr [esi + 014h]
test byte ptr [ecx + 0474h], 040h
je short loc_68fbd5
push edi
jmp near ptr loc_68fd32
loc_68fbd5:
mov eax, dword ptr [ecx + 046Ch]
test ah, 1
je near ptr loc_68fcd6
mov eax, dword ptr [esi + 0Ch]
cmp dword ptr [ecx + 058Ch], eax
je near ptr loc_68fcd6
test eax, eax
je near ptr loc_68fccb
mov ecx, dword ptr [eax + 014h]
test ecx, ecx
je short loc_68fc07
add ecx, 030h
jmp short loc_68fc0a
loc_68fc07:
lea ecx, [eax + 4]
loc_68fc0a:
mov eax, dword ptr [edi + 014h]
test eax, eax
je short loc_68fc16
add eax, 030h
jmp short loc_68fc19
loc_68fc16:
lea eax, [edi + 4]
loc_68fc19:
push ecx
push eax
lea ecx, [esp + 014h]
push ecx
call near ptr CVector__Sub
mov al, byte ptr [esi + 030h]
mov bl, 1
add esp, 0Ch
db 084h,0C3h ; test bl, al
je short loc_68fca3
mov eax, dword ptr [edi + 046Ch]
db 084h,0E3h ; test bl, ah
je short loc_68fc51
push edi
push 02C5h
mov ecx, esi
call near ptr sub_68c9e0
pop edi
pop esi
pop ebx
add esp, 0Ch
ret 4
loc_68fc51:
lea ecx, [esp + 0Ch]
call near ptr CVector__MagnitudeSqr
fcomp dword ptr ds:[unk_8599d0]
mov ecx, esi
push edi
fnstsw ax
test ah, 5
jp short loc_68fc7d
push 02BDh
call near ptr sub_68c9e0
pop edi
pop esi
pop ebx
add esp, 0Ch
ret 4
loc_68fc7d:
mov edx, dword ptr ds:[_ZN6CTimer22m_snTimeInMillisecondsE]
push 0390h
mov dword ptr [esi + 024h], edx
mov dword ptr [esi + 028h], 0BB8h
mov byte ptr [esi + 02Ch], bl
call near ptr sub_68c9e0
pop edi
pop esi
pop ebx
add esp, 0Ch
ret 4
loc_68fca3:
mov eax, dword ptr ds:[_ZN6CTimer22m_snTimeInMillisecondsE]
push edi
push 0390h
mov ecx, esi
mov dword ptr [esi + 024h], eax
mov dword ptr [esi + 028h], 0BB8h
mov byte ptr [esi + 02Ch], bl
call near ptr sub_68c9e0
pop edi
pop esi
pop ebx
add esp, 0Ch
ret 4
loc_68fccb:
mov ecx, dword ptr ds:[_ZN6CTimer22m_snTimeInMillisecondsE]
mov dword ptr [esi + 024h], ecx
jmp short loc_68fce9
loc_68fcd6:
mov edx, dword ptr ds:[_ZN6CTimer22m_snTimeInMillisecondsE]
mov dword ptr [esi + 024h], edx
jmp short loc_68fce9
loc_68fce1:
mov eax, dword ptr ds:[_ZN6CTimer22m_snTimeInMillisecondsE]
mov dword ptr [esi + 024h], eax
loc_68fce9:
push edi
mov dword ptr [esi + 028h], 0BB8h
push 0390h
mov ecx, esi
mov byte ptr [esi + 02Ch], 1
call near ptr sub_68c9e0
pop edi
pop esi
pop ebx
add esp, 0Ch
ret 4
loc_68fd0a:
mov bl, byte ptr [esi + 030h]
mov ecx, dword ptr [esp + 01Ch]
push ecx
or bl, 2
push 02C5h
mov ecx, esi
mov byte ptr [esi + 030h], bl
call near ptr sub_68c9e0
pop edi
pop esi
pop ebx
add esp, 0Ch
ret 4
loc_68fd2d:
mov edx, dword ptr [esp + 01Ch]
push edx
loc_68fd32:
push 0516h
mov ecx, esi
call near ptr sub_68c9e0
pop edi
pop esi
pop ebx
add esp, 0Ch
ret 4
db 090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
