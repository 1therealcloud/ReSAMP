.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _CLList__add:near
public _sub_552870
public loc_552880
public loc_552891
public loc_5528a0
public loc_5528ac
.text segment byte public use32 'CODE'
_sub_552870:
push ebx
mov ebx, dword ptr [esp + 8]
push esi
push edi
mov edi, ecx
mov esi, dword ptr [edi + 010h]
test esi, esi
je short loc_552891
loc_552880:
mov eax, dword ptr [esi]
push eax
mov ecx, ebx
call near ptr _CLList__add
mov esi, dword ptr [esi + 4]
test esi, esi
jne short loc_552880
loc_552891:
lea esi, [edi + 014h]
mov edi, 4
db 08Dh,0A4h,024h,00h,00h,00h,00h ; lea esp, [esp]
loc_5528a0:
mov ecx, dword ptr [esi]
test ecx, ecx
je short loc_5528ac
push ebx
call near ptr _sub_552870
loc_5528ac:
add esi, 4
dec edi
jne short loc_5528a0
pop edi
pop esi
pop ebx
ret 4
db 090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
