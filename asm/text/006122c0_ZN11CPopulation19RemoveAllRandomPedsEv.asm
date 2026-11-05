.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN4CPed12CanBeDeletedEv:near
extern _ZN6CPools11ms_pPedPoolE:byte
extern _ZN6CWorld6RemoveEP7CEntity:near
public _ZN11CPopulation19RemoveAllRandomPedsEv
public loc_6122e0
public loc_612315
public loc_61231b
.text segment byte public use32 'CODE'
_ZN11CPopulation19RemoveAllRandomPedsEv:
push ebp
mov ebp, dword ptr ds:[_ZN6CPools11ms_pPedPoolE]
push edi
mov edi, dword ptr [ebp + 8]
test edi, edi
je short loc_61231b
push ebx
mov ebx, edi
push esi
imul ebx, ebx, 07C4h
db 08Dh,0A4h,024h,00h,00h,00h,00h ; lea esp, [esp]
loc_6122e0:
mov eax, dword ptr [ebp + 4]
mov cl, byte ptr [edi + eax*1 - 1]
dec edi
sub ebx, 07C4h
test cl, cl
js short loc_612315
mov esi, dword ptr [ebp]
add esi, ebx
je short loc_612315
mov ecx, esi
call near ptr _ZN4CPed12CanBeDeletedEv
test al, al
je short loc_612315
push esi
call near ptr _ZN6CWorld6RemoveEP7CEntity
mov edx, dword ptr [esi]
add esp, 4
push 1
mov ecx, esi
call dword ptr [edx]
loc_612315:
test edi, edi
jne short loc_6122e0
pop esi
pop ebx
loc_61231b:
pop edi
pop ebp
ret
db 090h,090h
.text ends
end
