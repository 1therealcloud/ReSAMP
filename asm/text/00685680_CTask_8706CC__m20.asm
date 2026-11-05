.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern sub_685000:near
public CTask_8706CC__m20
public loc_685690
public loc_6856c8
public loc_6856cf
public loc_6856d4
public loc_6856e2
.text segment byte public use32 'CODE'
CTask_8706CC__m20:
push esi
mov esi, ecx
mov eax, dword ptr [esi + 0Ch]
test eax, eax
jne short loc_685690
xor eax, eax
pop esi
ret 4
loc_685690:
mov ecx, dword ptr [esi + 8]
mov eax, dword ptr [ecx]
push edi
xor edi, edi
call dword ptr [eax + 010h]
cmp eax, 0CBh
je short loc_6856cf
cmp eax, 02C0h
je short loc_6856c8
cmp eax, 038Bh
jne short loc_6856e2
mov ecx, dword ptr [esp + 0Ch]
push ecx
push 0CBh
mov ecx, esi
call near ptr sub_685000
mov edi, eax
pop edi
pop esi
ret 4
loc_6856c8:
mov edx, dword ptr [esp + 0Ch]
push edx
jmp short loc_6856d4
loc_6856cf:
mov eax, dword ptr [esp + 0Ch]
push eax
loc_6856d4:
push 038Bh
mov ecx, esi
call near ptr sub_685000
mov edi, eax
loc_6856e2:
mov eax, edi
pop edi
pop esi
ret 4
db 090h,090h,090h,090h,090h,090h,090h
.text ends
end
