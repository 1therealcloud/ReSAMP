.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _Znwj:near
extern sub_782e1d:near
public sub_782f4c
public loc_782f67
public loc_782f69
public loc_782f86
public loc_782f99
public loc_782fac
public loc_782fbf
public loc_782fd2
public loc_782fda
public loc_782fde
public loc_782fe0
.text segment byte public use32 'CODE'
sub_782f4c:
push esi
push edi
push 028h
mov edi, ecx
call near ptr _Znwj
test eax, eax
pop ecx
je short loc_782f67
mov ecx, eax
call near ptr sub_782e1d
mov esi, eax
jmp short loc_782f69
loc_782f67:
xor esi, esi
loc_782f69:
test esi, esi
je short loc_782fda
mov eax, dword ptr [edi + 010h]
mov dword ptr [esi + 010h], eax
mov ecx, dword ptr [edi + 014h]
test ecx, ecx
je short loc_782f86
mov eax, dword ptr [ecx]
call dword ptr [eax + 8]
test eax, eax
mov dword ptr [esi + 014h], eax
je short loc_782fd2
loc_782f86:
mov ecx, dword ptr [edi + 018h]
test ecx, ecx
je short loc_782f99
mov eax, dword ptr [ecx]
call dword ptr [eax + 8]
test eax, eax
mov dword ptr [esi + 018h], eax
je short loc_782fd2
loc_782f99:
mov ecx, dword ptr [edi + 01Ch]
test ecx, ecx
je short loc_782fac
mov eax, dword ptr [ecx]
call dword ptr [eax + 8]
test eax, eax
mov dword ptr [esi + 01Ch], eax
je short loc_782fd2
loc_782fac:
mov ecx, dword ptr [edi + 020h]
test ecx, ecx
je short loc_782fbf
mov eax, dword ptr [ecx]
call dword ptr [eax + 8]
test eax, eax
mov dword ptr [esi + 020h], eax
je short loc_782fd2
loc_782fbf:
mov ecx, dword ptr [edi + 024h]
test ecx, ecx
je short loc_782fde
mov eax, dword ptr [ecx]
call dword ptr [eax + 8]
test eax, eax
mov dword ptr [esi + 024h], eax
jne short loc_782fde
loc_782fd2:
mov eax, dword ptr [esi]
push 1
mov ecx, esi
call dword ptr [eax]
loc_782fda:
xor eax, eax
jmp short loc_782fe0
loc_782fde:
mov eax, esi
loc_782fe0:
pop edi
pop esi
ret
.text ends
end
