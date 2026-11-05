.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _Z13FindPlayerPedi:near
extern _Z15FindPlayerCoorsi:near
extern _ZN6CTimer22m_snTimeInMillisecondsE:byte
extern _ZNK19CPedGroupMembership27CountMembersExcludingLeaderEv:near
extern fZero:byte
extern sub_43aba0:near
extern unk_858b90:byte
extern unk_858c58:byte
extern unk_c09928:byte
public _ZN19CConversationForPed33IsPlayerInPositionForConversationEb
public loc_43ac57
public loc_43ac9b
public loc_43aca5
public loc_43ad3d
public loc_43ad6f
public loc_43ad7a
.text segment byte public use32 'CODE'
_ZN19CConversationForPed33IsPlayerInPositionForConversationEb:
sub esp, 0Ch
push esi
push edi
mov edi, ecx
mov eax, dword ptr [edi + 8]
mov ecx, dword ptr [eax + 014h]
test ecx, ecx
lea esi, [ecx + 030h]
jne short loc_43ac57
lea esi, [eax + 4]
loc_43ac57:
lea eax, [esp + 8]
push -1
push eax
call near ptr _Z15FindPlayerCoorsi
fld dword ptr [eax]
fsub dword ptr [esi]
add esp, 8
fld dword ptr [eax + 4]
fsub dword ptr [esi + 4]
fld dword ptr [eax + 8]
fsub dword ptr [esi + 8]
fld st(0)
fmul st(0), st(1)
fld st(2)
fmul st(0), st(3)
faddp st(1), st(0)
fld st(3)
fmul st(0), st(4)
faddp st(1), st(0)
fsqrt
fstp st(3)
fstp st(0)
fstp st(0)
fcomp dword ptr ds:[unk_858b90]
fnstsw ax
test ah, 041h
jne short loc_43aca5
loc_43ac9b:
pop edi
xor al, al
pop esi
add esp, 0Ch
ret 4
loc_43aca5:
mov ecx, dword ptr [edi + 8]
mov esi, dword ptr [ecx + 014h]
push -1
call near ptr _Z13FindPlayerPedi
mov eax, dword ptr [eax + 014h]
fld dword ptr [eax + 018h]
add eax, 010h
fmul dword ptr [esi + 018h]
add esp, 4
fld dword ptr [eax + 4]
fmul dword ptr [esi + 014h]
faddp st(1), st(0)
fld dword ptr [eax]
fmul dword ptr [esi + 010h]
faddp st(1), st(0)
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 041h
je short loc_43ac9b
push -1
call near ptr _Z13FindPlayerPedi
fld dword ptr [eax + 048h]
fld dword ptr [eax + 044h]
add eax, 044h
fld st(0)
add esp, 4
fmul st(0), st(1)
fld st(2)
fmul st(0), st(3)
faddp st(1), st(0)
fsqrt
fstp st(2)
fstp st(0)
fcomp dword ptr ds:[unk_858c58]
fnstsw ax
test ah, 041h
je short loc_43ac9b
mov esi, dword ptr [edi + 8]
push -1
call near ptr _Z13FindPlayerPedi
mov ecx, dword ptr [esi + 0764h]
add esp, 4
cmp ecx, eax
jne short loc_43ad3d
mov edx, dword ptr [esi + 0768h]
mov eax, dword ptr ds:[_ZN6CTimer22m_snTimeInMillisecondsE]
add edx, 01770h
cmp eax, edx
jb near ptr loc_43ac9b
loc_43ad3d:
push ebx
mov ebx, dword ptr [esp + 01Ch]
test bl, bl
je short loc_43ad7a
push -1
call near ptr _Z13FindPlayerPedi
mov eax, dword ptr [eax + 0480h]
mov ecx, dword ptr [eax + 038h]
imul ecx, ecx, 02D4h
add esp, 4
add ecx, offset unk_c09928
call near ptr _ZNK19CPedGroupMembership27CountMembersExcludingLeaderEv
cmp eax, 1
jl short loc_43ad7a
loc_43ad6f:
pop ebx
pop edi
xor al, al
pop esi
add esp, 0Ch
ret 4
loc_43ad7a:
push ebx
push -1
call near ptr _Z13FindPlayerPedi
add esp, 4
mov ecx, eax
call near ptr sub_43aba0
test al, al
je short loc_43ad6f
mov ecx, dword ptr [edi + 8]
push ebx
call near ptr sub_43aba0
pop ebx
test al, al
pop edi
setne al
pop esi
add esp, 0Ch
ret 4
db 090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
