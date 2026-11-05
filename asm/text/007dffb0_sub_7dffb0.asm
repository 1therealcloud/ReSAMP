.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern sub_7dff00:near
public sub_7dffb0
public loc_7e0005
public loc_7e0142
public loc_7e0155
.text segment byte public use32 'CODE'
sub_7dffb0:
push ebx
push ebp
push esi
mov esi, dword ptr [esp + 014h]
test esi, esi
push edi
je near ptr loc_7e0155
mov ebp, dword ptr [esp + 014h]
test ebp, ebp
je near ptr loc_7e0155
mov eax, dword ptr [esi + 01Ch]
test eax, eax
mov dword ptr [esp + 018h], eax
je near ptr loc_7e0155
mov ecx, 0Eh
mov edi, ebp
rep movsd
mov eax, dword ptr [ebp + 028h]
push 016B8h
push 1
push eax
call dword ptr [ebp + 020h]
mov ebx, eax
add esp, 0Ch
test ebx, ebx
jne short loc_7e0005
pop edi
pop esi
pop ebp
mov eax, 0FFFFFFFCh
pop ebx
ret
loc_7e0005:
mov esi, dword ptr [esp + 018h]
mov ecx, 05AEh
mov edi, ebx
mov dword ptr [ebp + 01Ch], ebx
rep movsd
mov ecx, dword ptr [ebx + 024h]
mov dword ptr [ebx], ebp
mov edx, dword ptr [ebp + 028h]
push 2
push ecx
push edx
call dword ptr [ebp + 020h]
mov dword ptr [ebx + 030h], eax
mov eax, dword ptr [ebx + 024h]
mov ecx, dword ptr [ebp + 028h]
push 2
push eax
push ecx
call dword ptr [ebp + 020h]
mov edx, dword ptr [ebx + 044h]
mov dword ptr [ebx + 038h], eax
mov eax, dword ptr [ebp + 028h]
push 2
push edx
push eax
call dword ptr [ebp + 020h]
mov ecx, dword ptr [ebx + 01694h]
mov dword ptr [ebx + 03Ch], eax
mov edx, dword ptr [ebp + 028h]
push 4
push ecx
push edx
call dword ptr [ebp + 020h]
mov edi, dword ptr [ebx + 030h]
add esp, 030h
test edi, edi
mov dword ptr [ebx + 8], eax
je near ptr loc_7e0142
mov ecx, dword ptr [ebx + 038h]
test ecx, ecx
je near ptr loc_7e0142
mov ecx, dword ptr [ebx + 03Ch]
test ecx, ecx
je near ptr loc_7e0142
test eax, eax
je near ptr loc_7e0142
mov ecx, dword ptr [ebx + 024h]
mov edx, dword ptr [esp + 018h]
add ecx, ecx
mov esi, dword ptr [edx + 030h]
mov ebp, ecx
shr ecx, 2
rep movsd
mov ecx, ebp
and ecx, 3
rep movsb
mov ecx, dword ptr [ebx + 024h]
mov esi, dword ptr [edx + 038h]
mov edi, dword ptr [ebx + 038h]
add ecx, ecx
mov ebp, ecx
shr ecx, 2
rep movsd
mov ecx, ebp
and ecx, 3
rep movsb
mov ecx, dword ptr [ebx + 044h]
mov esi, dword ptr [edx + 03Ch]
mov edi, dword ptr [ebx + 03Ch]
add ecx, ecx
mov ebp, ecx
shr ecx, 2
rep movsd
mov ecx, ebp
and ecx, 3
rep movsb
mov ecx, dword ptr [ebx + 0Ch]
mov esi, dword ptr [edx + 8]
mov edi, dword ptr [ebx + 8]
mov ebp, ecx
shr ecx, 2
rep movsd
mov ecx, ebp
and ecx, 3
rep movsb
mov ecx, dword ptr [edx + 010h]
mov edi, dword ptr [edx + 8]
mov esi, dword ptr [ebx + 8]
sub ecx, edi
add ecx, esi
pop edi
mov dword ptr [ebx + 010h], ecx
mov ecx, dword ptr [ebx + 01694h]
mov edx, ecx
shr edx, 1
lea eax, [eax + edx*2]
lea edx, [esi + ecx*2]
add ecx, edx
mov dword ptr [ebx + 0169Ch], eax
mov dword ptr [ebx + 01690h], ecx
lea eax, [ebx + 08Ch]
lea ecx, [ebx + 0980h]
lea edx, [ebx + 0A74h]
pop esi
mov dword ptr [ebx + 0B10h], eax
mov dword ptr [ebx + 0B1Ch], ecx
mov dword ptr [ebx + 0B28h], edx
pop ebp
xor eax, eax
pop ebx
ret
loc_7e0142:
push ebp
call near ptr sub_7dff00
add esp, 4
mov eax, 0FFFFFFFCh
pop edi
pop esi
pop ebp
pop ebx
ret
loc_7e0155:
pop edi
pop esi
pop ebp
mov eax, 0FFFFFFFEh
pop ebx
ret
db 090h
.text ends
end
