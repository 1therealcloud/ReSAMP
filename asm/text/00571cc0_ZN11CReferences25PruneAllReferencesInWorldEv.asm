.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN6CPools11ms_pPedPoolE:byte
extern _ZN6CPools14ms_pObjectPoolE:byte
extern _ZN6CPools15ms_pVehiclePoolE:byte
extern _ZN7CEntity15PruneReferencesEv:near
public _ZN11CReferences25PruneAllReferencesInWorldEv
public loc_571cd8
public loc_571cf5
public loc_571cf9
public loc_571d10
public loc_571d2d
public loc_571d31
public loc_571d46
public loc_571d63
public loc_571d67
.text segment byte public use32 'CODE'
_ZN11CReferences25PruneAllReferencesInWorldEv:
push ebx
push esi
push edi
mov edi, dword ptr ds:[_ZN6CPools11ms_pPedPoolE]
mov esi, dword ptr [edi + 8]
test esi, esi
je short loc_571cf9
mov ebx, esi
imul ebx, ebx, 07C4h
loc_571cd8:
mov eax, dword ptr [edi + 4]
mov cl, byte ptr [esi + eax*1 - 1]
dec esi
sub ebx, 07C4h
test cl, cl
js short loc_571cf5
mov ecx, dword ptr [edi]
add ecx, ebx
je short loc_571cf5
call near ptr _ZN7CEntity15PruneReferencesEv
loc_571cf5:
test esi, esi
jne short loc_571cd8
loc_571cf9:
mov ebx, dword ptr ds:[_ZN6CPools15ms_pVehiclePoolE]
mov esi, dword ptr [ebx + 8]
test esi, esi
je short loc_571d31
mov edi, esi
imul edi, edi, 0A18h
mov edi, edi
loc_571d10:
mov ecx, dword ptr [ebx + 4]
mov al, byte ptr [esi + ecx*1 - 1]
dec esi
sub edi, 0A18h
test al, al
js short loc_571d2d
mov ecx, dword ptr [ebx]
add ecx, edi
je short loc_571d2d
call near ptr _ZN7CEntity15PruneReferencesEv
loc_571d2d:
test esi, esi
jne short loc_571d10
loc_571d31:
mov ebx, dword ptr ds:[_ZN6CPools14ms_pObjectPoolE]
mov esi, dword ptr [ebx + 8]
test esi, esi
je short loc_571d67
mov edi, esi
imul edi, edi, 019Ch
loc_571d46:
mov edx, dword ptr [ebx + 4]
mov al, byte ptr [esi + edx*1 - 1]
dec esi
sub edi, 019Ch
test al, al
js short loc_571d63
mov ecx, dword ptr [ebx]
add ecx, edi
je short loc_571d63
call near ptr _ZN7CEntity15PruneReferencesEv
loc_571d63:
test esi, esi
jne short loc_571d46
loc_571d67:
pop edi
pop esi
pop ebx
ret
db 090h,090h,090h,090h,090h
.text ends
end
