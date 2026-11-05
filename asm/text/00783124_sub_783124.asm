.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _Znwj:near
extern sub_782fe4:near
public sub_783124
public loc_78313f
public loc_783141
public loc_78317f
public loc_783192
public loc_7831a8
public loc_7831b0
public loc_7831b4
public loc_7831b6
.text segment byte public use32 'CODE'
sub_783124:
push ebx
push ebp
push 050h
mov ebp, ecx
call near ptr _Znwj
test eax, eax
pop ecx
je short loc_78313f
mov ecx, eax
call near ptr sub_782fe4
mov ebx, eax
jmp short loc_783141
loc_78313f:
xor ebx, ebx
loc_783141:
test ebx, ebx
je short loc_7831b0
mov eax, dword ptr [ebp + 014h]
push esi
mov dword ptr [ebx + 014h], eax
mov eax, dword ptr [ebp + 018h]
push edi
mov dword ptr [ebx + 018h], eax
mov eax, dword ptr [ebp + 01Ch]
mov dword ptr [ebx + 01Ch], eax
mov eax, dword ptr [ebp + 028h]
push 8
pop ecx
mov dword ptr [ebx + 028h], eax
lea esi, [ebp + 030h]
lea edi, [ebx + 030h]
rep movsd
mov ecx, dword ptr [ebp + 010h]
test ecx, ecx
pop edi
pop esi
je short loc_78317f
mov eax, dword ptr [ecx]
call dword ptr [eax + 8]
test eax, eax
mov dword ptr [ebx + 010h], eax
je short loc_7831a8
loc_78317f:
mov ecx, dword ptr [ebp + 020h]
test ecx, ecx
je short loc_783192
mov eax, dword ptr [ecx]
call dword ptr [eax + 8]
test eax, eax
mov dword ptr [ebx + 020h], eax
je short loc_7831a8
loc_783192:
mov ebp, dword ptr [ebp + 024h]
test ebp, ebp
je short loc_7831b4
mov eax, dword ptr [ebp]
mov ecx, ebp
call dword ptr [eax + 8]
test eax, eax
mov dword ptr [ebx + 024h], eax
jne short loc_7831b4
loc_7831a8:
mov eax, dword ptr [ebx]
push 1
mov ecx, ebx
call dword ptr [eax]
loc_7831b0:
xor eax, eax
jmp short loc_7831b6
loc_7831b4:
mov eax, ebx
loc_7831b6:
pop ebp
pop ebx
ret
.text ends
end
