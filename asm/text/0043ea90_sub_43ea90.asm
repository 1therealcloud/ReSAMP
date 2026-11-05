.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN6CWorld21GetIsLineOfSightClearERK7CVectorS2_bbbbbbb:near
extern _ZN6CWorld22TestSphereAgainstWorldE7CVectorfP7CEntitybbbbbb:near
public sub_43ea90
public loc_43eaec
.text segment byte public use32 'CODE'
sub_43ea90:
push esi
mov esi, dword ptr [esp + 0Ch]
push 0
push 1
push 1
push 1
push 1
push 1
push 0
push 03EB33333h
sub esp, 0Ch
mov eax, esi
mov edx, dword ptr [eax]
mov ecx, esp
mov dword ptr [ecx], edx
mov edx, dword ptr [eax + 4]
mov eax, dword ptr [eax + 8]
mov dword ptr [ecx + 4], edx
mov dword ptr [ecx + 8], eax
call near ptr _ZN6CWorld22TestSphereAgainstWorldE7CVectorfP7CEntitybbbbbb
add esp, 02Ch
test eax, eax
jne short loc_43eaec
mov ecx, dword ptr [esp + 8]
push eax
push eax
push 1
push 1
push eax
push 1
push 1
push esi
push ecx
call near ptr _ZN6CWorld21GetIsLineOfSightClearERK7CVectorS2_bbbbbbb
add esp, 024h
test al, al
je short loc_43eaec
mov al, 1
pop esi
ret
loc_43eaec:
xor al, al
pop esi
ret
.text ends
end
