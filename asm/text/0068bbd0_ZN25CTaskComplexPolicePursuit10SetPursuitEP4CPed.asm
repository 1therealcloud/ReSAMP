.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _Z16FindPlayerWantedi:near
extern _ZN6CWorld7PlayersE:byte
extern _ZN7CEntity17RegisterReferenceEPPS_:near
extern _ZN7CEntity19CleanUpOldReferenceEPPS_:near
extern sub_563060:near
extern unk_8599d0:byte
extern unk_863a3c:byte
extern unk_b7cf28:byte
public _ZN25CTaskComplexPolicePursuit10SetPursuitEP4CPed
public loc_68bbfa
public loc_68bc06
public loc_68bc09
public loc_68bc87
public loc_68bc8f
public loc_68bcaa
public loc_68bcb6
public loc_68bcb9
public loc_68bd35
public loc_68bd39
public loc_68bd3b
public loc_68bd4a
public loc_68bd76
.text segment byte public use32 'CODE'
_ZN25CTaskComplexPolicePursuit10SetPursuitEP4CPed:
mov edx, dword ptr ds:[_ZN6CWorld7PlayersE]
fld dword ptr ds:[unk_863a3c]
push ebx
mov ebx, dword ptr [esp + 8]
push esi
push edi
xor edi, edi
test edx, edx
je near ptr loc_68bc8f
mov eax, dword ptr [ebx + 014h]
test eax, eax
lea esi, [eax + 030h]
jne short loc_68bbfa
lea esi, [ebx + 4]
loc_68bbfa:
mov eax, dword ptr [edx + 014h]
test eax, eax
je short loc_68bc06
add eax, 030h
jmp short loc_68bc09
loc_68bc06:
lea eax, [edx + 4]
loc_68bc09:
fld dword ptr [eax]
fsub dword ptr [esi]
fld dword ptr [eax + 4]
fsub dword ptr [esi + 4]
fld dword ptr [eax + 8]
fsub dword ptr [esi + 8]
fld st(0)
fmul st(0), st(1)
fld st(3)
fmul st(0), st(4)
faddp st(1), st(0)
fld st(2)
fmul st(0), st(3)
faddp st(1), st(0)
fstp dword ptr [esp + 010h]
fstp st(0)
fstp st(0)
fstp st(0)
fld dword ptr [esp + 010h]
fcomp dword ptr ds:[unk_863a3c]
fnstsw ax
test ah, 5
jp short loc_68bc8f
mov eax, dword ptr [edx + 046Ch]
test ah, 1
je short loc_68bc87
mov eax, dword ptr [edx + 058Ch]
fld dword ptr [eax + 04Ch]
add eax, 044h
fld dword ptr [eax + 4]
fld dword ptr [eax]
fld st(0)
fmul st(0), st(1)
fld st(2)
fmul st(0), st(3)
faddp st(1), st(0)
fld st(3)
fmul st(0), st(4)
faddp st(1), st(0)
fmul dword ptr [esp + 010h]
fcomp dword ptr ds:[unk_8599d0]
fstp st(0)
fnstsw ax
fstp st(0)
test ah, 5
fstp st(0)
jp short loc_68bc8f
loc_68bc87:
fstp st(0)
mov edi, edx
fld dword ptr [esp + 010h]
loc_68bc8f:
mov edx, dword ptr ds:[unk_b7cf28]
test edx, edx
je near ptr loc_68bd39
mov eax, dword ptr [ebx + 014h]
test eax, eax
lea esi, [eax + 030h]
jne short loc_68bcaa
lea esi, [ebx + 4]
loc_68bcaa:
mov eax, dword ptr [edx + 014h]
test eax, eax
je short loc_68bcb6
add eax, 030h
jmp short loc_68bcb9
loc_68bcb6:
lea eax, [edx + 4]
loc_68bcb9:
fld dword ptr [eax]
fsub dword ptr [esi]
fld dword ptr [eax + 4]
fsub dword ptr [esi + 4]
fld dword ptr [eax + 8]
fsub dword ptr [esi + 8]
fld st(0)
fmul st(0), st(1)
fld st(3)
fmul st(0), st(4)
faddp st(1), st(0)
fld st(2)
fmul st(0), st(3)
faddp st(1), st(0)
fstp dword ptr [esp + 010h]
fstp st(0)
fstp st(0)
fstp st(0)
fld dword ptr [esp + 010h]
fcomp st(1)
fnstsw ax
fstp st(0)
test ah, 5
jp short loc_68bd3b
mov eax, dword ptr [edx + 046Ch]
test ah, 1
je short loc_68bd35
mov eax, dword ptr [edx + 058Ch]
fld dword ptr [eax + 04Ch]
add eax, 044h
fld dword ptr [eax + 4]
fld dword ptr [eax]
fld st(0)
fmul st(0), st(1)
fld st(2)
fmul st(0), st(3)
faddp st(1), st(0)
fld st(3)
fmul st(0), st(4)
faddp st(1), st(0)
fmul dword ptr [esp + 010h]
fcomp dword ptr ds:[unk_8599d0]
fstp st(0)
fnstsw ax
fstp st(0)
test ah, 5
fstp st(0)
jp short loc_68bd3b
loc_68bd35:
mov edi, edx
jmp short loc_68bd3b
loc_68bd39:
fstp st(0)
loc_68bd3b:
lea esi, [ecx + 014h]
mov ecx, dword ptr [esi]
test ecx, ecx
je short loc_68bd4a
push esi
call near ptr _ZN7CEntity19CleanUpOldReferenceEPPS_
loc_68bd4a:
push -1
call near ptr _Z16FindPlayerWantedi
add esp, 4
test edi, edi
je short loc_68bd76
push ebx
mov ecx, eax
call near ptr sub_563060
test al, al
je short loc_68bd76
push esi
mov ecx, edi
mov dword ptr [esi], edi
call near ptr _ZN7CEntity17RegisterReferenceEPPS_
pop edi
pop esi
mov al, 1
pop ebx
ret 4
loc_68bd76:
pop edi
mov dword ptr [esi], 0
pop esi
xor al, al
pop ebx
ret 4
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
