.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN6List_c9RemoveAllEv:near
public _ZN18FurnitureManager_c4ExitEv
public loc_5911b5
public loc_5911c0
public loc_5911cf
.text segment byte public use32 'CODE'
_ZN18FurnitureManager_c4ExitEv:
push ebx
push esi
push edi
mov edi, ecx
lea ecx, [edi + 0206Ch]
call near ptr _ZN6List_c9RemoveAllEv
mov ebx, 9
loc_5911b5:
mov esi, dword ptr [edi]
test esi, esi
je short loc_5911cf
jmp short loc_5911c0
db 08Dh,049h,00h ; lea ecx, [ecx]
loc_5911c0:
lea ecx, [esi + 0Ch]
call near ptr _ZN6List_c9RemoveAllEv
mov esi, dword ptr [esi + 4]
test esi, esi
jne short loc_5911c0
loc_5911cf:
mov ecx, edi
call near ptr _ZN6List_c9RemoveAllEv
add edi, 0Ch
dec ebx
jne short loc_5911b5
pop edi
pop esi
pop ebx
ret
.text ends
end
