.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN8CGeneral16LimitRadianAngleEf:near
extern _ZN8CGeneral27GetRadianAngleBetweenPointsEffff:near
public sub_65fdd0
public loc_65fe3b
public loc_65fe66
public loc_65fe6e
public loc_65fe92
public loc_65fec2
.text segment byte public use32 'CODE'
sub_65fdd0:
sub esp, 01Ch
mov eax, dword ptr [ecx + 010h]
mov eax, dword ptr [eax + 014h]
mov ecx, dword ptr [ecx + 014h]
test ecx, ecx
push esi
push edi
lea edx, [eax + 010h]
mov esi, edx
mov edi, dword ptr [esi]
mov dword ptr [esp + 0Ch], edi
mov edi, dword ptr [esi + 4]
mov esi, dword ptr [esi + 8]
mov dword ptr [esp + 014h], esi
mov dword ptr [esp + 010h], edi
mov esi, eax
mov edi, dword ptr [esi]
mov dword ptr [esp + 018h], edi
mov edi, dword ptr [esi + 4]
mov esi, dword ptr [esi + 8]
mov dword ptr [esp + 01Ch], edi
mov dword ptr [esp + 020h], esi
je near ptr loc_65fec2
cmp ecx, 2
je near ptr loc_65fec2
cmp ecx, 1
je short loc_65fe92
cmp ecx, 3
je short loc_65fe92
cmp ecx, 4
jne short loc_65fe3b
mov esi, dword ptr [edx]
mov ecx, dword ptr [edx + 4]
mov edx, dword ptr [edx + 8]
mov dword ptr [esp + 020h], edx
jmp short loc_65fe6e
loc_65fe3b:
cmp ecx, 5
jne short loc_65fe66
fld dword ptr [esp + 0Ch]
fchs
fstp dword ptr [esp + 018h]
fld dword ptr [esp + 010h]
fchs
fstp dword ptr [esp + 01Ch]
fld dword ptr [esp + 014h]
fchs
fstp dword ptr [esp + 020h]
mov eax, dword ptr [esp + 020h]
mov dword ptr [esp + 020h], eax
loc_65fe66:
mov ecx, dword ptr [esp + 01Ch]
mov esi, dword ptr [esp + 018h]
loc_65fe6e:
push 0
push 0
push ecx
push esi
call near ptr _ZN8CGeneral27GetRadianAngleBetweenPointsEffff
fstp dword ptr [esp + 018h]
mov ecx, dword ptr [esp + 018h]
push ecx
call near ptr _ZN8CGeneral16LimitRadianAngleEf
add esp, 014h
pop edi
pop esi
add esp, 01Ch
ret 4
loc_65fe92:
fld dword ptr [esp + 018h]
fchs
fstp dword ptr [esp + 0Ch]
mov esi, dword ptr [esp + 0Ch]
fld dword ptr [esp + 01Ch]
fchs
fstp dword ptr [esp + 010h]
fld dword ptr [esp + 020h]
mov ecx, dword ptr [esp + 010h]
fchs
fstp dword ptr [esp + 014h]
mov edx, dword ptr [esp + 014h]
mov dword ptr [esp + 020h], edx
jmp short loc_65fe6e
loc_65fec2:
mov esi, dword ptr [eax]
mov ecx, dword ptr [eax + 4]
mov eax, dword ptr [eax + 8]
mov dword ptr [esp + 020h], eax
jmp short loc_65fe6e
.text ends
end
